# Upstream: https://github.com/GoogleCloudPlatform/cloud-foundation-fabric/tree/v58.0.0/modules/logging-bucket
# Commit: 6f8e3dfeaf4219c1505035c5dab72585a38bf025
locals {
  resource_name = contains(["_Default", "_Required"], coalesce(var.name, "")) ? var.name : module.label.id
}

module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "logging-bucket")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source        = "../upstream/cloud-foundation-fabric/modules/logging-bucket"
  count         = module.label.enabled ? 1 : 0
  context       = var.context
  description   = var.description
  kms_key_name  = var.kms_key_name
  location      = var.location
  locked        = var.locked
  log_analytics = var.log_analytics
  name          = local.resource_name
  parent        = var.parent
  parent_type   = var.parent_type
  retention     = var.retention
  tag_bindings  = var.tag_bindings
  views         = var.views
}
