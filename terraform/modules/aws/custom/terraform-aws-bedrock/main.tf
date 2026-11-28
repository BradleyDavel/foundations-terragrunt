locals {
  enabled = module.this.enabled

  # Create application inference profiles for single-region models; use system ARNs for eu.*/us.* profiles.
  # Cross-region cost attribution is handled by the application or workload.
  single_region_models = toset([
    for m in var.enabled_models : m
    if lookup(var.cross_region_model_sources, m, null) == null
  ])
}

data "aws_region" "current" {}
data "aws_caller_identity" "current" {}

# Create inference profiles for cost tracking (single-region models only)
resource "aws_bedrock_inference_profile" "models" {
  for_each = local.enabled && var.create_inference_profiles ? local.single_region_models : toset([])

  name        = substr("${module.this.id}-${replace(replace(each.value, ".", "-"), ":", "-")}", 0, 64)
  description = "Inference profile for ${each.value} in ${module.this.environment}"

  model_source {
    copy_from = "arn:aws:bedrock:${data.aws_region.current.region}::foundation-model/${each.value}"
  }

  tags = merge(
    module.this.tags,
    {
      Model      = each.value
      Purpose    = "ai-agent-service"
      CostCenter = "machine-learning"
    }
  )
}

locals {
  application_inference_profiles = {
    for key, profile in var.application_inference_profiles : key => merge(profile, {
      resolved_source_arn = profile.source_arn != null ? profile.source_arn : var.application_inference_profile_source_arn
    })
  }
}

resource "aws_bedrock_inference_profile" "application" {
  for_each = local.enabled ? local.application_inference_profiles : {}

  name        = join("-", compact([module.this.namespace, each.value.environment, each.value.capability]))
  description = each.value.description != null ? each.value.description : "${each.value.capability} (${each.value.worker}) in ${each.value.environment}"

  model_source {
    copy_from = each.value.resolved_source_arn
  }

  tags = merge(
    module.this.tags,
    {
      capability    = each.value.capability
      environment   = each.value.environment
      worker        = each.value.worker
      "cost-centre" = each.value.cost_centre
    }
  )

  lifecycle {
    precondition {
      condition     = each.value.resolved_source_arn != null
      error_message = "Application inference profile ${each.key} has no source: set its source_arn or application_inference_profile_source_arn."
    }
  }
}
