# Custom ECR pull-through cache configuration.

data "aws_caller_identity" "current" {
  count = module.this.enabled ? 1 : 0
}

data "aws_region" "current" {
  count = module.this.enabled ? 1 : 0
}

locals {
  pull_through_cache_enabled_prefixes = compact([
    var.pull_through_cache_docker_hub_enabled ? var.pull_through_cache_docker_hub_prefix : "",
    var.pull_through_cache_ecr_public_enabled ? var.pull_through_cache_ecr_public_prefix : "",
    var.pull_through_cache_quay_enabled ? var.pull_through_cache_quay_prefix : "",
    var.pull_through_cache_ghcr_enabled ? var.pull_through_cache_ghcr_prefix : "",
  ])

  pull_through_cache_registry_policy_enabled = (
    module.this.enabled
    && var.pull_through_cache_registry_policy_enabled
    && (
      length(var.pull_through_cache_registry_policy_principal_arns) > 0
      || length(var.pull_through_cache_registry_policy_organization_ids) > 0
    )
    && length(local.pull_through_cache_enabled_prefixes) > 0
  )
}

data "aws_iam_policy_document" "pull_through_cache_registry" {
  count = local.pull_through_cache_registry_policy_enabled ? 1 : 0

  statement {
    sid    = "AllowOrgPullThroughCacheImport"
    effect = "Allow"

    principals {
      identifiers = length(var.pull_through_cache_registry_policy_principal_arns) > 0 ? var.pull_through_cache_registry_policy_principal_arns : ["*"]
      type        = length(var.pull_through_cache_registry_policy_principal_arns) > 0 ? "AWS" : "*"
    }

    dynamic "condition" {
      for_each = length(var.pull_through_cache_registry_policy_principal_arns) > 0 ? [] : [var.pull_through_cache_registry_policy_organization_ids]
      content {
        test     = "StringEquals"
        values   = condition.value
        variable = "aws:PrincipalOrgID"
      }
    }

    actions = [
      "ecr:CreateRepository",
      "ecr:BatchImportUpstreamImage",
    ]

    resources = [
      for prefix in local.pull_through_cache_enabled_prefixes :
      "arn:${data.aws_partition.current.partition}:ecr:${one(data.aws_region.current[*].name)}:${one(data.aws_caller_identity.current[*].account_id)}:repository/${prefix}/*"
    ]
  }
}

resource "aws_ecr_registry_policy" "pull_through_cache" {
  count = local.pull_through_cache_registry_policy_enabled ? 1 : 0

  policy = data.aws_iam_policy_document.pull_through_cache_registry[0].json
}

# -----------------------------------------------------------------------------
# Docker Hub Pull-Through Cache
# -----------------------------------------------------------------------------
resource "aws_ecr_pull_through_cache_rule" "docker_hub" {
  count = module.this.enabled && var.pull_through_cache_docker_hub_enabled ? 1 : 0

  ecr_repository_prefix = var.pull_through_cache_docker_hub_prefix
  upstream_registry_url = "registry-1.docker.io"
  credential_arn        = var.pull_through_cache_docker_hub_credential_arn
}

# -----------------------------------------------------------------------------
# ECR Public Pull-Through Cache
# -----------------------------------------------------------------------------
resource "aws_ecr_pull_through_cache_rule" "ecr_public" {
  count = module.this.enabled && var.pull_through_cache_ecr_public_enabled ? 1 : 0

  ecr_repository_prefix = var.pull_through_cache_ecr_public_prefix
  upstream_registry_url = "public.ecr.aws"
}

# -----------------------------------------------------------------------------
# Quay.io Pull-Through Cache
# -----------------------------------------------------------------------------
resource "aws_ecr_pull_through_cache_rule" "quay" {
  count = module.this.enabled && var.pull_through_cache_quay_enabled ? 1 : 0

  ecr_repository_prefix = var.pull_through_cache_quay_prefix
  upstream_registry_url = "quay.io"
}

# -----------------------------------------------------------------------------
# GitHub Container Registry Pull-Through Cache
# -----------------------------------------------------------------------------
resource "aws_ecr_pull_through_cache_rule" "ghcr" {
  count = module.this.enabled && var.pull_through_cache_ghcr_enabled ? 1 : 0

  ecr_repository_prefix = var.pull_through_cache_ghcr_prefix
  upstream_registry_url = "ghcr.io"
  credential_arn        = var.pull_through_cache_ghcr_credential_arn
}

# -----------------------------------------------------------------------------
# Repository Creation Templates for Pull-Through Cache Repositories
# -----------------------------------------------------------------------------
resource "aws_ecr_repository_creation_template" "pull_through_cache" {
  for_each = toset(module.this.enabled && var.pull_through_cache_repository_creation_templates_enabled ? local.pull_through_cache_enabled_prefixes : [])

  prefix               = each.value
  description          = "Repository defaults for ${each.value} pull-through cache repositories"
  applied_for          = var.pull_through_cache_repository_creation_template_applied_for
  image_tag_mutability = var.pull_through_cache_repository_creation_template_image_tag_mutability

  repository_policy = local.organizations_readonly_access_non_empty ? data.aws_iam_policy_document.organizations_readonly_access[0].json : null
  lifecycle_policy  = var.pull_through_cache_repository_creation_template_lifecycle_policy_enabled ? local.lifecycle_policy : null
}

# -----------------------------------------------------------------------------
# Registry Scanning Configuration
# -----------------------------------------------------------------------------
resource "aws_ecr_registry_scanning_configuration" "this" {
  count = module.this.enabled && var.pull_through_cache_enable_scanning ? 1 : 0

  scan_type = var.pull_through_cache_scan_type

  dynamic "rule" {
    for_each = var.pull_through_cache_scanning_rules
    content {
      scan_frequency = rule.value.scan_frequency
      repository_filter {
        filter      = rule.value.filter
        filter_type = rule.value.filter_type
      }
    }
  }
}
