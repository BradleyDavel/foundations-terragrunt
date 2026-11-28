locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-dns-zone"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  name           = "<private-domain>"
  zone_type      = "PRIMARY"
  scope          = "PRIVATE"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # defined_tags = {}
  # dnssec_state = null
  # freeform_tags = {}
  # resolution_mode = null
  # view_id = null
  # external_downstreams = []
  # external_masters = []
  # timeouts = null
  # naming_context = {}
}
