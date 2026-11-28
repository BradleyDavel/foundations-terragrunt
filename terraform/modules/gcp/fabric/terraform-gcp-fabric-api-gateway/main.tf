# Upstream: https://github.com/GoogleCloudPlatform/cloud-foundation-fabric/tree/v58.0.0/modules/api-gateway
# Commit: 6f8e3dfeaf4219c1505035c5dab72585a38bf025
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.api_id, try(var.naming_context.name, null), "api-gateway")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                 = "../upstream/cloud-foundation-fabric/modules/api-gateway"
  count                  = module.label.enabled ? 1 : 0
  api_id                 = module.label.id
  iam                    = var.iam
  labels                 = module.label.labels
  project_id             = var.project_id
  region                 = var.region
  service_account_create = var.service_account_create
  service_account_email  = var.service_account_email
  spec                   = var.spec
}
