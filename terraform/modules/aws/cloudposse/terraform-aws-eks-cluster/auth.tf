# EKS API authentication for node roles and discovered SSO permission-set roles.

data "aws_region" "current" {}

# Discover the IAM role that AWS Identity Center (SSO) creates for each permission set name
data "aws_iam_roles" "sso_permission_set" {
  for_each    = local.enabled ? var.sso_access_map : {}
  path_prefix = "/aws-reserved/sso.amazonaws.com/${var.sso_region}/"
  name_regex  = "^AWSReservedSSO_${each.key}_.+$"
}


locals {
  # Extract the cluster certificate for use in OIDC configuration
  certificate_authority_data = try(aws_eks_cluster.default[0].certificate_authority[0]["data"], "")

  #############################################################################
  # EKS access policy name/ARN helpers
  #############################################################################
  eks_policy_short_abbreviation_map = {
    # List available policies with: aws eks list-access-policies --output table
    Admin        = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminPolicy"
    ClusterAdmin = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
    Edit         = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy"
    View         = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"
  }

  eks_policy_abbreviation_map = merge(
    { for k, v in local.eks_policy_short_abbreviation_map : format("AmazonEKS%sPolicy", k) => v },
    local.eks_policy_short_abbreviation_map
  )

  # Discover SSO permission-set roles and apply their configured policies and access scopes.

  # Map permission set name -> discovered SSO IAM role ARN (or null if not found)
  sso_permission_set_role_arn_map = (
    local.enabled
    ? {
      for ps_name, cfg in var.sso_access_map :
      ps_name => try(one(data.aws_iam_roles.sso_permission_set[ps_name].arns), null)
    }
    : {}
  )

  # Key discovered SSO access entries by role ARN.
  sso_access_entry_map = {
    for ps_name, cfg in var.sso_access_map :
    local.sso_permission_set_role_arn_map[ps_name] => {
      type              = "STANDARD"
      kubernetes_groups = []
      access_policy_associations = {
        # Expand policy from short/full-name/ARN to ARN if possible
        try(local.eks_policy_abbreviation_map[cfg.policy], cfg.policy) = {
          access_scope = {
            type       = try(cfg.access_scope.type, "cluster")
            namespaces = try(cfg.access_scope.namespaces, null)
          }
        }
      }
    }
    if local.enabled && local.sso_permission_set_role_arn_map[ps_name] != null
  }

  # Expand SSO policy associations for each principal.
  eks_access_policy_association_product_map_effective = merge(flatten([
    for principal_arn, v in local.sso_access_entry_map : [
      for policy_arn, vv in v.access_policy_associations : {
        format("%s-%s", principal_arn, policy_arn) = {
          principal_arn = principal_arn
          policy_arn    = policy_arn
        }
      }
    ]
  ])...)
}


# API authentication requires a node-role access entry so worker nodes can join.
resource "aws_eks_access_entry" "workers_linux" {
  count = local.enabled ? 1 : 0

  cluster_name  = local.eks_cluster_id
  principal_arn = local.eks_workers_role_arn
  type          = "EC2_LINUX"

  tags = module.this.tags
}

resource "aws_eks_access_entry" "karpenter_linux" {
  count = local.enabled && local.karpenter_enabled ? 1 : 0

  cluster_name = local.eks_cluster_id
  principal_arn = format(
    "arn:%s:iam::%s:role/%s",
    local.aws_partition,
    data.aws_caller_identity.current.account_id,
    local.karpenter_node_role_name
  )
  type = "EC2_LINUX"

  tags = module.this.tags

  depends_on = [
    module.eks_blueprints_addons,
  ]
}

# Access entries and policies for discovered SSO roles.
resource "aws_eks_access_entry" "map" {
  for_each = { for k, v in local.sso_access_entry_map : k => v if local.enabled }

  cluster_name      = local.eks_cluster_id
  principal_arn     = each.key
  kubernetes_groups = try(each.value.kubernetes_groups, [])
  type              = try(each.value.type, "STANDARD")

  tags = module.this.tags
}

resource "aws_eks_access_policy_association" "map" {
  for_each = local.enabled ? local.eks_access_policy_association_product_map_effective : {}

  cluster_name  = local.eks_cluster_id
  principal_arn = each.value.principal_arn
  policy_arn    = each.value.policy_arn

  access_scope {
    type       = local.sso_access_entry_map[each.value.principal_arn].access_policy_associations[each.value.policy_arn].access_scope.type
    namespaces = local.sso_access_entry_map[each.value.principal_arn].access_policy_associations[each.value.policy_arn].access_scope.namespaces
  }

  depends_on = [
    aws_eks_access_entry.workers_linux,
    aws_eks_access_entry.map,
    aws_eks_access_entry.linux,
    aws_eks_access_entry.windows,
  ]
}

# Additional node-role access entries.
resource "aws_eks_access_entry" "linux" {
  count = local.enabled ? length(lookup(var.access_entries_for_nodes, "EC2_LINUX", [])) : 0

  cluster_name  = local.eks_cluster_id
  principal_arn = var.access_entries_for_nodes.EC2_LINUX[count.index]
  type          = "EC2_LINUX"

  tags = module.this.tags
}

resource "aws_eks_access_entry" "windows" {
  count = local.enabled ? length(lookup(var.access_entries_for_nodes, "EC2_WINDOWS", [])) : 0

  cluster_name  = local.eks_cluster_id
  principal_arn = var.access_entries_for_nodes.EC2_WINDOWS[count.index]
  type          = "EC2_WINDOWS"

  tags = module.this.tags
}
