locals {
  base_source_url = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-cloud-guard"
  tenancy_vars    = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
}

inputs = {
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # cloud_guard_configuration = null
  # enable_output = true
  # module_name = "cloud-guard"
  # compartments_dependency = null
  # detector_recipes_order = ["threat", "configuration", "activity"]
  # responder_recipes_order = ["default"]
  # naming_context = {}
}
