# This composite creates IAM policies; run it in the home region and manage replica buckets in separate regional units.
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-service-connectors"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid
  service_connectors_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # compartments_dependency = null
  # topics_dependency = null
  # streams_dependency = null
  # functions_dependency = null
  # logs_dependency = null
  # kms_dependency = null
  # enable_output = true
  # module_name = "service-connectors"
  # naming_context = {}
}
