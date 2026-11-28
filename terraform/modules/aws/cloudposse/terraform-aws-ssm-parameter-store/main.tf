# Copied from cloudposse/terraform-aws-ssm-parameter-store 0.13.0.
# Local change: the ignore_value_changes resource ignores ALL attribute changes,
# not just `value` (see its lifecycle block below).

locals {
  enabled                       = module.this.enabled
  parameter_write               = local.enabled && !var.ignore_value_changes ? { for e in var.parameter_write : e.name => merge(var.parameter_write_defaults, e) } : {}
  parameter_write_ignore_values = local.enabled && var.ignore_value_changes ? { for e in var.parameter_write : e.name => merge(var.parameter_write_defaults, e) } : {}
  parameter_read                = local.enabled ? var.parameter_read : []
}

data "aws_ssm_parameter" "read" {
  count = length(local.parameter_read)
  name  = element(local.parameter_read, count.index)
}

resource "aws_ssm_parameter" "default" {
  for_each = local.parameter_write
  name     = each.key

  description = each.value.description
  type        = each.value.type
  tier        = each.value.tier
  key_id      = each.value.type == "SecureString" && length(var.kms_arn) > 0 ? var.kms_arn : ""
  value       = each.value.value
  # Keep overwrite = true with AWS provider v5 so existing parameter values can be updated.
  # https://github.com/hashicorp/terraform-provider-aws/issues/25636#issuecomment-1623661159
  overwrite       = each.value.overwrite
  allowed_pattern = each.value.allowed_pattern
  data_type       = each.value.data_type

  tags = module.this.tags
}

resource "aws_ssm_parameter" "ignore_value_changes" {
  for_each = local.parameter_write_ignore_values
  name     = each.key

  description     = each.value.description
  type            = each.value.type
  tier            = each.value.tier
  key_id          = each.value.type == "SecureString" && length(var.kms_arn) > 0 ? var.kms_arn : ""
  value           = each.value.value
  overwrite       = each.value.overwrite
  allowed_pattern = each.value.allowed_pattern
  data_type       = each.value.data_type

  tags = module.this.tags

  # Create/delete parameters with Terraform; application deployments own value, description and tier.
  # Ignoring updates avoids replacing an application-managed parameter with its bootstrap placeholder.
  lifecycle {
    ignore_changes = all
  }
}
