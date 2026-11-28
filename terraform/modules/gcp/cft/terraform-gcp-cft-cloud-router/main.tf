# Upstream: https://github.com/terraform-google-modules/terraform-google-cloud-router/tree/v9.1.0
# Commit: fb2e999f013c128bc85b60f2fb6dfd1a445adad6
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "cloud-router")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                        = "../upstream/terraform-google-cloud-router"
  count                         = module.label.enabled ? 1 : 0
  name                          = module.label.id
  network                       = var.network
  project_id                    = var.project_id
  region                        = var.region
  description                   = var.description
  encrypted_interconnect_router = var.encrypted_interconnect_router
  bgp                           = var.bgp
  nats                          = var.nats
}
