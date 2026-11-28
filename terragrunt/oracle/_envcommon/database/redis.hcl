locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-redis"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id     = local.compartment_vars.locals.oci_compartment_ocid
  node_count         = 1
  node_memory_in_gbs = 1
  software_version   = "<software-version>"
  subnet_id          = "<subnet-id>"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # backup_id = null
  # cluster_mode = null
  # defined_tags = {}
  # display_name = null
  # freeform_tags = {}
  # nsg_ids = null
  # oci_cache_config_set_id = null
  # primary_cluster_id = null
  # security_attributes = null
  # shard_count = null
  # import_from_object_storage_details = []
  # timeouts = null
  # naming_context = {}
}
