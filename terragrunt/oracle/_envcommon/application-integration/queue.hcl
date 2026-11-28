locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-queue"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # channel_consumption_limit = null
  # custom_encryption_key_id = null
  # dead_letter_queue_delivery_count = null
  # defined_tags = {}
  # display_name = null
  # freeform_tags = {}
  # purge_trigger = null
  # purge_type = null
  # retention_in_seconds = null
  # timeout_in_seconds = null
  # visibility_in_seconds = null
  # capabilities = []
  # timeouts = null
  # naming_context = {}
}
