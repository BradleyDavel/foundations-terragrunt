# IAM-enabled configurations run in the tenancy home region; other regions use existing IAM permissions.
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-autonomous-database"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid
  autonomous_databases_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid,
    "databases" = {
      "main" = {
        "db_name"                  = "<database-name>",
        "is_dedicated"             = false,
        "admin_password_secret_id" = "<admin-password-secret-ocid>",
        "compartment_id"           = local.compartment_vars.locals.oci_compartment_ocid
      }
    }
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # enable_output = true
  # module_name = "autonomous_database"
  # compartments_dependency = null
  # network_dependency = null
  # secrets_dependency = null
  # kms_dependency = null
  # vaults_dependency = null
  # databases_dependency = null
  # naming_context = {}
}
