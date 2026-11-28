include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/network-connectivity-center.hcl"
  expose = true
}

locals {
  region_vars        = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  preprod_project    = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/projects/preprod-project/project.hcl")
  production_project = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/projects/production-project/project.hcl")
}

dependency "shared" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/vpc/main"
  mock_outputs = {
    network_id = "projects/example-shared/global/networks/example-shared-euw2"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "preprod" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/projects/preprod-project/europe-west2/product/shared/network/vpc/main"
  mock_outputs = {
    network_id = "projects/example-preprod/global/networks/example-preprod-euw2"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "production" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/projects/production-project/europe-west2/product/shared/network/vpc/main"
  mock_outputs = {
    network_id = "projects/example-production/global/networks/example-production-euw2"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "vpn" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/ha-vpn/main"
  mock_outputs = {
    tunnel_self_links = {
      tunnel1 = "https://www.googleapis.com/compute/v1/projects/example-shared/regions/europe-west2/vpnTunnels/tunnel1"
      tunnel2 = "https://www.googleapis.com/compute/v1/projects/example-shared/regions/europe-west2/vpnTunnels/tunnel2"
    }
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  ncc_hub_preset_topology = "STAR"
  ncc_groups = {
    center = {
      name = "center"
    }
    edge = {
      name                 = "edge"
      auto_accept_projects = [local.preprod_project.locals.gcp_project_id, local.production_project.locals.gcp_project_id]
    }
  }
  vpc_spokes = {
    "shared-${local.region_vars.locals.gcp_region_code}" = {
      uri   = dependency.shared.outputs.network_id
      group = "center"
    }
    "preprod-${local.region_vars.locals.gcp_region_code}" = {
      uri   = dependency.preprod.outputs.network_id
      group = "edge"
    }
    "production-${local.region_vars.locals.gcp_region_code}" = {
      uri   = dependency.production.outputs.network_id
      group = "edge"
    }
  }
  hybrid_spokes = {
    "vpn-${local.region_vars.locals.gcp_region_code}" = {
      location                   = local.region_vars.locals.gcp_region
      uris                       = values(dependency.vpn.outputs.tunnel_self_links)
      type                       = "vpn"
      group                      = "center"
      site_to_site_data_transfer = false
      include_import_ranges      = ["ALL_IPV4_RANGES"]
    }
  }
}
