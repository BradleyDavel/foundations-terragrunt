locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-alarms"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  alarms_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid,
    "alarms" = {
      "example" = {
        "display_name"   = "<display-name>",
        "compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
      }
    }
  }
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # compartments_dependency = null
  # topics_dependency = null
  # streams_dependency = null
  # enable_output = true
  # module_name = "alarms"
  # naming_context = {}
}
