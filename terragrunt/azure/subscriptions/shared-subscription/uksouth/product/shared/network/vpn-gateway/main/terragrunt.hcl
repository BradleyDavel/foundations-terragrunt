include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/vpn-gateway.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/subscriptions/shared-subscription/uksouth/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

dependency "resource_group" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/management-governance/resource-group/main"
  mock_outputs = {
    name = "example-rg"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "hub" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/virtual-wan/main"
  mock_outputs = {
    id                      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualWans/example"
    hub_id                  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualHubs/example"
    default_route_table_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualHubs/example/hubRouteTables/defaultRouteTable"
    isolated_route_table_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualHubs/example/hubRouteTables/isolated-spokes"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  resource_group_name = dependency.resource_group.outputs.name
  virtual_hub_id      = dependency.hub.outputs.hub_id
  virtual_wan_id      = dependency.hub.outputs.id
  sites = {
    external = {
      ip_address    = local.vpn_peer.ip_address
      address_cidrs = local.vpn_peer.cidrs
      bgp = {
        asn             = local.vpn_peer.asn
        peering_address = local.vpn_peer.bgp_address
      }
    }
  }
  shared_keys = {
    external = get_env("AZURE_VPN_SHARED_KEY_UKSOUTH")
  }
  routing = {
    associated_route_table     = dependency.hub.outputs.default_route_table_id
    propagated_route_table_ids = [dependency.hub.outputs.default_route_table_id, dependency.hub.outputs.isolated_route_table_id]
  }
}
