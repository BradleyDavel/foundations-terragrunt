locals {
  base_source_url = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-base-database"
  tenancy_vars    = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
}

inputs = {
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # db_systems_configuration = null
  # compartments_dependency = null
  # network_dependency = null
  # kms_dependency = null
  # secrets_dependency = null
  # recovery_service_dependency = null
  # enable_output = true
  # module_name = "base_database"
  # naming_context = {}
}
