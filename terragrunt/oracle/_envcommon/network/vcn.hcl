locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-vcn"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  tenancy_id     = local.tenancy_vars.locals.oci_tenancy_ocid
  region         = local.region_vars.locals.oci_region

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # label_prefix = "none"
  # freeform_tags = {
  #     terraformed = "Please do not edit manually"
  #     module      = "oracle-terraform-modules/vcn/oci"
  #   }
  # defined_tags = null
  # create_internet_gateway = false
  # create_nat_gateway = false
  # create_service_gateway = false
  # enable_ipv6 = false
  # vcn_is_oracle_gua_allocation_enabled = true
  # vcn_ipv6private_cidr_blocks = []
  # vcn_byoipv6cidr_details = []
  # lockdown_default_seclist = true
  # nat_gateway_public_ip_id = "none"
  # vcn_cidrs = ["10.0.0.0/16"]
  # vcn_dns_label = "vcnmodule"
  # vcn_name = null
  # internet_gateway_display_name = "internet-gateway"
  # local_peering_gateways = null
  # nat_gateway_display_name = "nat-gateway"
  # service_gateway_display_name = "service-gateway"
  # internet_gateway_route_rules = null
  # nat_gateway_route_rules = null
  # attached_drg_id = null
  # subnets = {}
  # enable_vcn_logging = false
  # log_retention_duration = 30
  # naming_context = {}
}
