locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-subnet"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  vcn_id         = "<vcn-id>"
  ig_route_id    = "<ig-route-id>"
  nat_route_id   = "<nat-route-id>"
  tenancy_id     = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # subnets = {}
  # enable_ipv6 = false
  # nat_ipv4_igw_ipv6_route_id = null
  # defined_tags = null
  # freeform_tags = {
  #     terraformed = "Please do not edit manually"
  #     module      = "oracle-terraform-modules/vcn/oci"
  #   }
  # naming_context = {}
}
