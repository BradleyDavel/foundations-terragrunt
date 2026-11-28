include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/virtual-wan.hcl"
  expose = true
}

locals {
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

dependency "resource_group" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/management-governance/resource-group/main"
  mock_outputs = {
    name = "example-rg"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "shared" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/subscriptions/shared-subscription/uksouth/product/shared/network/virtual-network/main"
  mock_outputs = {
    resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualNetworks/shared"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "preprod" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/subscriptions/preprod-subscription/uksouth/product/shared/network/virtual-network/main"
  mock_outputs = {
    resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualNetworks/preprod"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "production" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/subscriptions/production-subscription/uksouth/product/shared/network/virtual-network/main"
  mock_outputs = {
    resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.Network/virtualNetworks/production"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  resource_group_name = dependency.resource_group.outputs.name
  hub_address_prefix  = "10.48.0.0/23"
  connections = {
    shared = {
      virtual_network_id = dependency.shared.outputs.resource_id
      shared             = true
    }
    preprod = {
      virtual_network_id = dependency.preprod.outputs.resource_id
      shared             = false
    }
    production = {
      virtual_network_id = dependency.production.outputs.resource_id
      shared             = false
    }
  }
}
