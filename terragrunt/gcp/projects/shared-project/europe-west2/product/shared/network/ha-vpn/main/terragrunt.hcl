include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/ha-vpn.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/projects/shared-project/europe-west2/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

dependency "shared" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/projects/shared-project/europe-west2/product/shared/network/vpc/main"
  mock_outputs = {
    network_self_link = "https://www.googleapis.com/compute/v1/projects/example-shared/global/networks/example-shared-0"
    network_id        = "projects/example-shared/global/networks/example-shared-0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "preprod" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/projects/preprod-project/europe-west2/product/shared/network/vpc/main"
  mock_outputs = {
    network_self_link = "https://www.googleapis.com/compute/v1/projects/example-preprod/global/networks/example-preprod-0"
    network_id        = "projects/example-preprod/global/networks/example-preprod-0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependency "production" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/projects/production-project/europe-west2/product/shared/network/vpc/main"
  mock_outputs = {
    network_self_link = "https://www.googleapis.com/compute/v1/projects/example-production/global/networks/example-production-0"
    network_id        = "projects/example-production/global/networks/example-production-0"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  network    = dependency.shared.outputs.network_self_link
  router_asn = 64514
  router_advertise_config = {
    groups    = []
    ip_ranges = { for role, cidr in local.network_cidrs : cidr => role }
    mode      = "CUSTOM"
  }
  peer_external_gateway = {
    redundancy_type = "SINGLE_IP_INTERNALLY_REDUNDANT"
    interfaces = [{
      id         = 0
      ip_address = local.vpn_peer.ip_address
    }]
  }
  tunnels = {
    tunnel1 = {
      bgp_peer = {
        address = "169.254.60.2"
        asn     = local.vpn_peer.asn
      }
      bgp_session_range               = "169.254.60.1/30"
      vpn_gateway_interface           = 0
      peer_external_gateway_interface = 0
      ike_version                     = 2
    }
    tunnel2 = {
      bgp_peer = {
        address = "169.254.60.6"
        asn     = local.vpn_peer.asn
      }
      bgp_session_range               = "169.254.60.5/30"
      vpn_gateway_interface           = 1
      peer_external_gateway_interface = 0
      ike_version                     = 2
    }
  }
}
