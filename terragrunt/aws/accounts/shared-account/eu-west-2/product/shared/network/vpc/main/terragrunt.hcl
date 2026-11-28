include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/vpc.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/eu-west-2/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

dependency "tgw" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/eu-west-2/product/shared/network/tgw/main"
  mock_outputs = {
    transit_gateway_id = "tgw-0123456789abcdef0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  vpc_cidr_block                 = local.network_cidrs.shared
  public_subnets_cidr_block      = cidrsubnet(local.network_cidrs.shared, 4, 0)
  private_subnets_cidr_block     = cidrsubnet(local.network_cidrs.shared, 4, 1)
  isolated_subnets_cidr_block    = cidrsubnet(local.network_cidrs.shared, 4, 2)
  tgw_subnets_cidr_block         = cidrsubnet(local.network_cidrs.shared, 8, 48)
  create_tgw_attachment          = true
  transit_gateway_id             = dependency.tgw.outputs.transit_gateway_id
  use_default_route_tgw_rtb      = true
  public_tgw_routes_cidr_blocks  = concat([for key, cidr in local.network_cidrs : cidr if key != "shared"], local.vpn_peer.cidrs)
  private_tgw_routes_cidr_blocks = concat([for key, cidr in local.network_cidrs : cidr if key != "shared"], local.vpn_peer.cidrs)
  semi_isolated_routed_subnets   = concat([for key, cidr in local.network_cidrs : cidr if key != "shared"], local.vpn_peer.cidrs)
  strict_nacl_defaults           = false
}
