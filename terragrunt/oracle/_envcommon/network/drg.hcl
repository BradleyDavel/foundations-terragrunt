locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-drg"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # drg_compartment_id = null
  # label_prefix = "none"
  # freeform_tags = {
  #     terraformed = "Please do not edit manually"
  #     module      = "oracle-terraform-modules/vcn/oci//modules/drg"
  #   }
  # defined_tags = null
  # drg_display_name = null
  # drg_vcn_attachments = null
  # drg_id = null
  # remote_peering_connections = null
  # naming_context = {}
}
