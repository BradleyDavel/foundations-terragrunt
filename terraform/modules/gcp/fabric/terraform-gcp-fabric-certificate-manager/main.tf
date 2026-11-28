# Upstream: https://github.com/GoogleCloudPlatform/cloud-foundation-fabric/tree/v58.0.0/modules/certificate-manager
# Commit: 6f8e3dfeaf4219c1505035c5dab72585a38bf025
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "certificate-manager")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source             = "../upstream/cloud-foundation-fabric/modules/certificate-manager"
  count              = module.label.enabled ? 1 : 0
  certificates       = var.certificates
  dns_authorizations = var.dns_authorizations
  issuance_configs   = var.issuance_configs
  map                = var.map
  project_id         = var.project_id
}
