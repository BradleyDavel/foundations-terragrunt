locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-functions-application"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  subnet_ids     = ["<subnet-ids>"]

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # config = null
  # defined_tags = {}
  # display_name = null
  # freeform_tags = {}
  # network_security_group_ids = null
  # security_attributes = null
  # shape = null
  # syslog_url = null
  # image_policy_config = []
  # logging = []
  # timeouts = null
  # trace_config = []
  # naming_context = {}
}
