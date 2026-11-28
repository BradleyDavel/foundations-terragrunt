include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/drg.hcl"
  expose = true
}

locals {
  shared_compartment = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/tenancies/shared-tenancy/compartments/shared-compartment/compartment.hcl")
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

dependency "vcn" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/vcn/main"
  mock_outputs = {
    vcn_id = "ocid1.vcn.oc1.us-ashburn-1.example"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  drg_compartment_id = local.shared_compartment.locals.oci_compartment_ocid
  drg_id             = dependency.hub.outputs.provisioned_dynamic_routing_gateway_ids["HUB-DRG"]
  drg_vcn_attachments = {
    production = {
      vcn_id                    = dependency.vcn.outputs.vcn_id
      vcn_transit_routing_rt_id = null
      drg_route_table_id        = null
    }
  }
}
