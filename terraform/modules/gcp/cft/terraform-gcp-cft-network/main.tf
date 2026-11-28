# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.network_name, try(var.naming_context.name, null), "network")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                                    = "../upstream/terraform-google-network"
  count                                     = module.label.enabled ? 1 : 0
  project_id                                = var.project_id
  network_name                              = module.label.id
  routing_mode                              = var.routing_mode
  shared_vpc_host                           = var.shared_vpc_host
  subnets_region                            = var.subnets_region
  subnets                                   = var.subnets
  secondary_ranges                          = var.secondary_ranges
  routes                                    = var.routes
  firewall_rules                            = var.firewall_rules
  delete_default_internet_gateway_routes    = var.delete_default_internet_gateway_routes
  description                               = var.description
  auto_create_subnetworks                   = var.auto_create_subnetworks
  mtu                                       = var.mtu
  ingress_rules                             = var.ingress_rules
  egress_rules                              = var.egress_rules
  enable_ipv6_ula                           = var.enable_ipv6_ula
  internal_ipv6_range                       = var.internal_ipv6_range
  network_firewall_policy_enforcement_order = var.network_firewall_policy_enforcement_order
  network_profile                           = var.network_profile
  bgp_always_compare_med                    = var.bgp_always_compare_med
  bgp_best_path_selection_mode              = var.bgp_best_path_selection_mode
  bgp_inter_region_cost                     = var.bgp_inter_region_cost
  private_service_access_config             = var.private_service_access_config
}
