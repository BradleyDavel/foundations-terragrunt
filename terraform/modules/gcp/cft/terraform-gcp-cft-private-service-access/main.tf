# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1/modules/private-service-access
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.address_name, try(var.naming_context.name, null), "private-service-access")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source        = "../upstream/terraform-google-network/modules/private-service-access"
  count         = module.label.enabled ? 1 : 0
  project_id    = var.project_id
  network_id    = var.network_id
  address_name  = module.label.id
  prefix_length = var.prefix_length
}
