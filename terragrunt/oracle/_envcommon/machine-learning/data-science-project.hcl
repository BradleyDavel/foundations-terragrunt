locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-data-science-project"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # defined_tags = {}
  # description = null
  # display_name = null
  # freeform_tags = {}
  # timeouts = null
  # naming_context = {}
}
