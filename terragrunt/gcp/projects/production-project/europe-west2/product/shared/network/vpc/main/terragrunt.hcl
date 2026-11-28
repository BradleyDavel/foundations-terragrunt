include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/vpc.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/projects/shared-project/europe-west2/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  subnets = [{
    subnet_name           = "workloads"
    subnet_ip             = local.network_cidrs.production
    subnet_region         = "europe-west2"
    subnet_private_access = "true"
    subnet_flow_logs      = "true"
  }]
  routing_mode            = "REGIONAL"
  auto_create_subnetworks = false
}
