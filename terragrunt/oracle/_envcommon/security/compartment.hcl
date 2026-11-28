locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-compartment"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id          = local.tenancy_vars.locals.oci_tenancy_ocid
  tenancy_ocid            = local.tenancy_vars.locals.oci_tenancy_ocid
  compartment_name        = local.compartment_vars.locals.oci_compartment_name
  compartment_description = "<compartment-description>"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # compartment_create = true
  # enable_delete = false
  # naming_context = {}
}
