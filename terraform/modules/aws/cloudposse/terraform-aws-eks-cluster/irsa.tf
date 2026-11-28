locals {
  # Roles that manage their own IAM in this account (no external_role_arn set).
  irsa_roles_local = {
    for k, v in var.irsa_roles : k => v
    if try(v.external_role_arn, null) == null
  }
  # Roles that delegate to a pre-existing IAM role in another account.
  irsa_roles_external = {
    for k, v in var.irsa_roles : k => v
    if try(v.external_role_arn, null) != null
  }

  secrets_manager_read_write_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"
  irsa_uses_secrets_read_write = anytrue([
    for v in local.irsa_roles_local : contains(v.policy_arns, local.secrets_manager_read_write_arn)
  ])
}

# External Secrets only reads; roles that list SecretsManagerReadWrite get this instead.
resource "aws_iam_policy" "irsa_secrets_read_only" {
  count = local.irsa_uses_secrets_read_write ? 1 : 0
  name  = "${module.this.id}-secrets-read-only"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:DescribeSecret",
        "secretsmanager:BatchGetSecretValue",
        "secretsmanager:ListSecrets",
      ]
      Resource = "*"
    }]
  })

  tags = module.this.tags
}

module "irsa_roles" {
  for_each = local.irsa_roles_local

  source  = "terraform-aws-modules/iam/aws//modules/iam-role-for-service-accounts-eks"
  version = "5.55.0"

  role_name_prefix = coalesce(each.value.role_name_prefix, each.key)

  allow_self_assume_role = false

  oidc_providers = {
    main = {
      provider_arn               = one(aws_iam_openid_connect_provider.default[*].arn)
      namespace_service_accounts = each.value.namespace_service_accounts
    }
  }

  role_policy_arns = {
    for idx, arn in each.value.policy_arns :
    "policy-${idx}" => arn == local.secrets_manager_read_write_arn ? one(aws_iam_policy.irsa_secrets_read_only[*].arn) : arn
  }

  tags = module.label.tags

  depends_on = [
    aws_iam_openid_connect_provider.default,
  ]
}

locals {
  irsa_inline_policies = merge([
    for role_key, role_def in local.irsa_roles_local : {
      for policy_name, policy_json in try(role_def.inline_policies, {}) :
      "${role_key}:${policy_name}" => {
        role_key     = role_key
        policy_name  = policy_name
        policy_json  = policy_json
      }
    }
  ]...)
  # Flatten all namespace:serviceaccount pairs into a single map.
  # Includes both local-account roles and external-role-arn roles when create_serviceaccount == true.
  irsa_service_accounts = merge([
    for role_key, role_def in var.irsa_roles : {
      for ns_sa in role_def.namespace_service_accounts :
      "${role_key}:${ns_sa}" => {
        role_key      = role_key
        namespace     = split(":", ns_sa)[0]
        name          = split(":", ns_sa)[1]
        annotations   = try(role_def.serviceaccount_annotations, {})
        labels        = try(role_def.serviceaccount_labels, {})
        external_role = try(role_def.external_role_arn, null)
      }
    } if try(role_def.create_serviceaccount, false)
  ]...)

  # Unique set of namespaces required by IRSA service accounts
  irsa_required_namespaces = toset([
    for sa in local.irsa_service_accounts : sa.namespace
  ])
}

# Ensure each required namespace exists before creating service accounts.
# ignore_changes = all makes this idempotent: if the namespace was already
# created elsewhere (e.g., main.tf), Terraform adopts it without conflict.
resource "kubernetes_namespace" "irsa" {
  for_each = local.irsa_required_namespaces

  metadata {
    name = each.key
    labels = {
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }

  lifecycle {
    ignore_changes = all
  }

  depends_on = [
    aws_eks_cluster.default,
    aws_eks_node_group.default,
    aws_eks_access_entry.map,
    aws_eks_access_policy_association.map,
  ]
}

resource "aws_iam_role_policy" "irsa_inline" {
  for_each = local.irsa_inline_policies

  name   = each.value.policy_name
  role   = module.irsa_roles[each.value.role_key].iam_role_name
  policy = each.value.policy_json
}

resource "kubernetes_service_account_v1" "irsa" {
  for_each = local.irsa_service_accounts

  metadata {
    name      = each.value.name
    namespace = each.value.namespace

    # When external_role_arn is set the IAM role lives in another account (e.g. management).
    # The pod identity webhook injects AWS_ROLE_ARN pointing there; the management account
    # role's trust policy must allow sts:AssumeRoleWithWebIdentity from this cluster's OIDC.
    annotations = merge(
      each.value.annotations,
      {
        "eks.amazonaws.com/role-arn" = coalesce(
          each.value.external_role,
          try(module.irsa_roles[each.value.role_key].iam_role_arn, null)
        )
      }
    )

    labels = each.value.labels
  }

  # Optional, but nice: ensures SA gets recreated cleanly if needed
  automount_service_account_token = true

  depends_on = [
    module.irsa_roles,
    kubernetes_namespace.irsa,
  ]
}