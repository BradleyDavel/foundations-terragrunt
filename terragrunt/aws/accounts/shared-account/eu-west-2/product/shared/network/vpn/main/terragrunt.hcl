include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/vpn.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/eu-west-2/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

dependency "tgw" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/tgw/main"
  mock_outputs = {
    transit_gateway_id = "tgw-0123456789abcdef0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/vpc/main"
  mock_outputs = {
    vpc_id = "vpc-0123456789abcdef0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  customer_gateway_ip_address         = local.vpn_peer.ip_address
  customer_gateway_bgp_asn            = local.vpn_peer.asn
  vpn_connection_static_routes_only   = false
  transit_gateway_enabled             = true
  existing_transit_gateway_id         = dependency.tgw.outputs.transit_gateway_id
  transit_gateway_route_table_id      = null
  vpc_id                              = dependency.vpc.outputs.vpc_id
  route_table_ids                     = []
  vpn_connection_tunnel1_ike_versions = ["ikev2"]
  vpn_connection_tunnel2_ike_versions = ["ikev2"]
}
