locals {
  # Key addons by name for convenient lookups
  addons_by_name = {
    for a in var.addons : a.addon_name => a
  }

  # Only create IRSA for addons that declare at least 1 policy ARN or assume role ARN
  addons_requiring_irsa = {
    for name, addon in local.addons_by_name :
    name => addon
    if length(try(addon.policy_arns, [])) > 0 || length(try(addon.assume_role_arns, [])) > 0
  }

  # Build the namespace:serviceaccount string for IRSA trust.
  # Defaults to "<addon_name>:<addon_name>" unless overridden.
  addon_namespace_service_accounts = {
    for name, addon in local.addons_requiring_irsa :
    name => format(
      "%s:%s",
      coalesce(try(addon.namespace, null), name),
      coalesce(try(addon.service_account_name, null), name)
    )
  }
}

# creates IRSA roles for addons that declare policy_arns
module "addon_irsa_roles" {
  for_each = local.addons_requiring_irsa

  source  = "terraform-aws-modules/iam/aws//modules/iam-role-for-service-accounts-eks"
  version = "5.55.0"

  role_name_prefix       = each.key
  allow_self_assume_role = false

  oidc_providers = {
    main = {
      provider_arn = one(aws_iam_openid_connect_provider.default[*].arn)

      # Use computed namespace/serviceaccount (supports kube-system / custom SA names)
      namespace_service_accounts = [
        local.addon_namespace_service_accounts[each.key]
      ]
    }
  }

  role_policy_arns = {
    for idx, arn in try(each.value.policy_arns, []) :
    "policy-${idx}" => arn
  }

  tags = module.label.tags

  depends_on = [
    aws_iam_openid_connect_provider.default
  ]
}

# Add inline policies for addons that need to assume other roles
resource "aws_iam_role_policy" "addon_assume_role" {
  for_each = {
    for name, addon in local.addons_requiring_irsa :
    name => addon
    if length(try(addon.assume_role_arns, [])) > 0
  }

  name = "${each.key}-assume-role"
  role = module.addon_irsa_roles[each.key].iam_role_name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "sts:AssumeRole"
        Resource = each.value.assume_role_arns
      }
    ]
  })
}

locals {
  addons_without_depends_on = {
    for k, v in local.addons_by_name : k => v
    if length(try(v.depends_on, [])) == 0
  }

  addons_with_depends_on = {
    for k, v in local.addons_by_name : k => v
    if length(try(v.depends_on, [])) > 0
  }
}

# creates eks addons without depends_on, wiring in IRSA roles where applicable
resource "aws_eks_addon" "cluster" {
  for_each = local.enabled ? local.addons_without_depends_on : {}

  cluster_name         = one(aws_eks_cluster.default[*].name)
  addon_name           = each.key
  addon_version        = try(each.value.addon_version, null)
  configuration_values = try(each.value.configuration_values, null)

  resolve_conflicts_on_create = try(
    each.value.resolve_conflicts_on_create,
    try(replace(each.value.resolve_conflicts, "PRESERVE", "NONE"), null)
  )

  resolve_conflicts_on_update = try(
    each.value.resolve_conflicts_on_update,
    try(each.value.resolve_conflicts, null)
  )

  # Auto-wire IRSA (unchanged)
  service_account_role_arn = (
    try(each.value.service_account_role_arn, null) != null && try(each.value.service_account_role_arn, "") != ""
    ? each.value.service_account_role_arn
    : try(module.addon_irsa_roles[each.key].iam_role_arn, null)
  )

  dynamic "pod_identity_association" {
    for_each = merge({}, try(each.value.pod_identity_association, {}))

    content {
      service_account = pod_identity_association.key
      role_arn        = pod_identity_association.value
    }
  }

  tags = merge(module.label.tags, try(each.value.additional_tags, {}))

  depends_on = [
    var.addons_depends_on,
    aws_eks_cluster.default,
    aws_iam_openid_connect_provider.default,
    aws_eks_node_group.default,
    module.eks_blueprints_addons,
    module.addon_irsa_roles
  ]

  timeouts {
    create = try(each.value.create_timeout, null)
    update = try(each.value.update_timeout, null)
    delete = try(each.value.delete_timeout, null)
  }
}

# creates eks addons with dependencies, wiring in IRSA roles where applicable
resource "aws_eks_addon" "cluster_delayed" {
  for_each = local.enabled ? local.addons_with_depends_on : {}

  cluster_name         = one(aws_eks_cluster.default[*].name)
  addon_name           = each.key
  addon_version        = try(each.value.addon_version, null)
  configuration_values = try(each.value.configuration_values, null)

  resolve_conflicts_on_create = try(
    each.value.resolve_conflicts_on_create,
    try(replace(each.value.resolve_conflicts, "PRESERVE", "NONE"), null)
  )

  resolve_conflicts_on_update = try(
    each.value.resolve_conflicts_on_update,
    try(each.value.resolve_conflicts, null)
  )

  # Auto-wire IRSA
  service_account_role_arn = (
    try(each.value.service_account_role_arn, null) != null && try(each.value.service_account_role_arn, "") != ""
    ? each.value.service_account_role_arn
    : try(module.addon_irsa_roles[each.key].iam_role_arn, null)
  )

  dynamic "pod_identity_association" {
    for_each = merge({}, try(each.value.pod_identity_association, {}))

    content {
      service_account = pod_identity_association.key
      role_arn        = pod_identity_association.value
    }
  }

  tags = merge(module.label.tags, try(each.value.additional_tags, {}))

  depends_on = [
    var.addons_depends_on,
    aws_eks_cluster.default,
    aws_iam_openid_connect_provider.default,
    aws_eks_node_group.default,
    module.eks_blueprints_addons,
    module.addon_irsa_roles,
    aws_eks_addon.cluster
  ]

  timeouts {
    create = try(each.value.create_timeout, null)
    update = try(each.value.update_timeout, null)
    delete = try(each.value.delete_timeout, null)
  }
}
