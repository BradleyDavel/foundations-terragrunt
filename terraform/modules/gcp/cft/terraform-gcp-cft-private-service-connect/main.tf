# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1/modules/private-service-connect
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.private_service_connect_name, try(var.naming_context.name, null), "private-service-connect")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                       = "../upstream/terraform-google-network/modules/private-service-connect"
  count                        = module.label.enabled ? 1 : 0
  project_id                   = var.project_id
  network_self_link            = var.network_self_link
  dns_code                     = var.dns_code
  private_service_connect_name = module.label.id
  private_service_connect_ip   = var.private_service_connect_ip
  forwarding_rule_name         = var.forwarding_rule_name
  forwarding_rule_target       = var.forwarding_rule_target
  service_directory_namespace  = var.service_directory_namespace
  service_directory_region     = var.service_directory_region
  psc_global_access            = var.psc_global_access
  universe_domain              = var.universe_domain
  pkg_dev_domain               = var.pkg_dev_domain
  enable_gcr_dns               = var.enable_gcr_dns
}
