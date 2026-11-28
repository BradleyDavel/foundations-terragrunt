# Upstream: https://github.com/terraform-google-modules/terraform-google-cloud-dns/tree/v7.2.1
# Commit: 35cd6de8e64722b05e5d387485460169dc8653e2
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "cloud-dns")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                             = "../upstream/terraform-google-cloud-dns"
  count                              = module.label.enabled ? 1 : 0
  domain                             = var.domain
  name                               = module.label.id
  private_visibility_config_networks = var.private_visibility_config_networks
  gke_clusters_list                  = var.gke_clusters_list
  project_id                         = var.project_id
  target_name_server_addresses       = var.target_name_server_addresses
  target_network                     = var.target_network
  description                        = var.description
  type                               = var.type
  dnssec_config                      = var.dnssec_config
  labels                             = module.label.labels
  default_key_specs_key              = var.default_key_specs_key
  default_key_specs_zone             = var.default_key_specs_zone
  force_destroy                      = var.force_destroy
  service_namespace_url              = var.service_namespace_url
  recordsets                         = var.recordsets
  enable_logging                     = var.enable_logging
  iam_choice                         = var.iam_choice
  member                             = var.member
  members                            = var.members
  role                               = var.role
}
