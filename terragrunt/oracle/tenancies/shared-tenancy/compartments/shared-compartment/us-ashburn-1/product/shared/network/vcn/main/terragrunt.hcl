include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/vcn.hcl"
  expose = true
}

locals {
  region_vars   = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/tenancies/shared-tenancy/compartments/shared-compartment/us-ashburn-1/region.hcl")
  network_cidrs = local.shared_region.locals.network_cidrs
  vpn_peer      = local.shared_region.locals.vpn_peer
}

dependency "hub" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/tenancies/shared-tenancy/compartments/shared-compartment/us-ashburn-1/product/shared/network/drg/main"
  mock_outputs = {
    provisioned_dynamic_routing_gateway_ids = {
      HUB-DRG = "ocid1.drg.oc1.us-ashburn-1.example"
    }
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  vcn_cidrs               = [local.network_cidrs.shared]
  vcn_dns_label           = "shared"
  attached_drg_id         = dependency.hub.outputs.provisioned_dynamic_routing_gateway_ids["HUB-DRG"]
  create_nat_gateway      = true
  create_internet_gateway = false
  create_service_gateway  = false
  nat_gateway_route_rules = [for cidr in concat([for key, cidr in local.network_cidrs : cidr if key != "shared"], local.vpn_peer.cidrs) : { destination = cidr, destination_type = "CIDR_BLOCK", network_entity_id = "drg", description = "Shared and VPN connectivity" }]
  subnets = {
    workloads = {
      type       = "private"
      cidr_block = cidrsubnet(local.network_cidrs.shared, 4, 1)
      dns_label  = "workloads"
    }
  }
}
