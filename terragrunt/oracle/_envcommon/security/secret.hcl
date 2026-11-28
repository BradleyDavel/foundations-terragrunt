locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-secret"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  key_id         = "<key-id>"
  vault_id       = "<vault-id>"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # defined_tags = {}
  # description = null
  # enable_auto_generation = null
  # freeform_tags = {}
  # metadata = null
  # secret_name = null
  # replication_config = []
  # rotation_config = []
  # secret_content = []
  # secret_generation_context = []
  # secret_rules = []
  # timeouts = null
  # naming_context = {}
}
