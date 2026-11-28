locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-container-repository"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # defined_tags = {}
  # display_name = null
  # freeform_tags = {}
  # is_immutable = null
  # is_public = null
  # is_top_level = null
  # multi_region_peers = null
  # repository_type = null
  # upstream_secret_id = null
  # upstream_url = null
  # upstream_username = null
  # readme = []
  # timeouts = null
  # naming_context = {}
}
