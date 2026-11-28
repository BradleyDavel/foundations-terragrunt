include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/virtual-network.hcl"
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
    name        = "example-rg"
    resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  parent_id     = dependency.resource_group.outputs.resource_id
  address_space = [local.network_cidrs.production]
  subnets = {
    workloads = {
      name             = "workloads"
      address_prefixes = [cidrsubnet(local.network_cidrs.production, 4, 1)]
    }
  }
}
