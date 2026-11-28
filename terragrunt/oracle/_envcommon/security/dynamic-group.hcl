locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-dynamic-group"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  tenancy_ocid          = local.tenancy_vars.locals.oci_tenancy_ocid
  policy_compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  matching_rule         = "<matching-rule>"
  policy_statements     = ["<least-privilege-policy-statement>"]

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # dynamic_group_name = null
  # dynamic_group_description = null
  # dynamic_group_create = true
  # policy_name = null
  # policy_description = null
  # naming_context = {}
}
