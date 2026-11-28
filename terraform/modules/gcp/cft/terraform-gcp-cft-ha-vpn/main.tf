# Upstream: https://github.com/terraform-google-modules/terraform-google-vpn/tree/v7.1.0/modules/vpn_ha
# Commit: b6bdac14a3f972325edadcfff02cf2c0fb9a4dc0
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "ha-vpn")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                           = "../upstream/terraform-google-vpn/modules/vpn_ha"
  count                            = module.label.enabled ? 1 : 0
  peer_external_gateway            = var.peer_external_gateway
  peer_gcp_gateway                 = var.peer_gcp_gateway
  name                             = module.label.id
  stack_type                       = var.stack_type
  interconnect_attachment          = var.interconnect_attachment
  network                          = var.network
  project_id                       = var.project_id
  region                           = var.region
  route_priority                   = var.route_priority
  router_advertise_config          = var.router_advertise_config
  router_asn                       = var.router_asn
  keepalive_interval               = var.keepalive_interval
  router_name                      = var.router_name
  tunnels                          = var.tunnels
  vpn_gateway_self_link            = var.vpn_gateway_self_link
  create_vpn_gateway               = var.create_vpn_gateway
  labels                           = module.label.labels
  external_vpn_gateway_description = var.external_vpn_gateway_description
  ipsec_secret_length              = var.ipsec_secret_length
}
