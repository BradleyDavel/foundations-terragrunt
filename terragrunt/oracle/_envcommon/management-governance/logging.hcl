locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-logging"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  logging_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
  }
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # enable_output = true
  # module_name = "logging"
  # compartments_dependency = null
  # log_groups_dependency = null
  # naming_context = {}
}
