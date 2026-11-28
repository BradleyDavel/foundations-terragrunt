locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-streams"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  streams_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # compartments_dependency = null
  # kms_dependency = null
  # network_dependency = null
  # enable_output = true
  # module_name = "streams"
  # naming_context = {}
}
