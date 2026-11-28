locals {
  base_source_url = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-budgets"
  tenancy_vars    = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
}

inputs = {
  tenancy_ocid          = local.tenancy_vars.locals.oci_tenancy_ocid
  budgets_configuration = {}

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # module_name = "budgets"
  # compartments_dependency = null
  # naming_context = {}
}
