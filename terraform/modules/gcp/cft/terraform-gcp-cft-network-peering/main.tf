# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1/modules/network-peering
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "network-peering")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                                    = "../upstream/terraform-google-network/modules/network-peering"
  count                                     = module.label.enabled ? 1 : 0
  prefix                                    = var.prefix
  local_network                             = var.local_network
  peer_network                              = var.peer_network
  export_peer_custom_routes                 = var.export_peer_custom_routes
  export_local_custom_routes                = var.export_local_custom_routes
  export_peer_subnet_routes_with_public_ip  = var.export_peer_subnet_routes_with_public_ip
  export_local_subnet_routes_with_public_ip = var.export_local_subnet_routes_with_public_ip
  module_depends_on                         = var.module_depends_on
  stack_type                                = var.stack_type
}
