locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-postgresql"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  db_version     = "<db-version>"
  shape          = "<shape>"
  network_details = [{
    "subnet_id" = "<subnet-id>"
  }]
  storage_details = [{
    "is_regionally_durable" = false,
    "system_type"           = "<system-type>"
  }]

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # allow_major_version_upgrade = null
  # apply_change_mode_to_stand_alone = null
  # apply_config = null
  # config_id = null
  # defined_tags = {}
  # description = null
  # display_name = null
  # freeform_tags = {}
  # instance_count = null
  # instance_memory_size_in_gbs = null
  # instance_ocpu_count = null
  # state = null
  # system_type = null
  # upgrade_options = null
  # credentials = []
  # instances_details = []
  # kerberos_auth_details = []
  # management_policy = []
  # odsp_insight_details = []
  # patch_operations = []
  # replication_config = []
  # database_source = []
  # timeouts = null
  # naming_context = {}
}
