locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-api-gateway"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  endpoint_type  = "PRIVATE"
  subnet_id      = "<subnet-id>"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # certificate_id = null
  # defined_tags = {}
  # display_name = null
  # freeform_tags = {}
  # ip_mode = null
  # is_lock_override = null
  # network_security_group_ids = null
  # ca_bundles = []
  # ipv4address_configuration = []
  # ipv6address_configuration = []
  # locks = []
  # response_cache_details = []
  # timeouts = null
  # naming_context = {}
}
