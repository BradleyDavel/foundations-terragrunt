locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-object-storage-bucket"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  namespace      = local.tenancy_vars.locals.oci_object_storage_namespace

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # access_type = null
  # auto_tiering = null
  # bucket_scope = null
  # defined_tags = {}
  # freeform_tags = {}
  # is_bucket_key_enabled = null
  # kms_key_id = null
  # metadata = null
  # name = null
  # object_events_enabled = null
  # storage_tier = null
  # versioning = null
  # retention_rules = []
  # timeouts = null
  # naming_context = {}
}
