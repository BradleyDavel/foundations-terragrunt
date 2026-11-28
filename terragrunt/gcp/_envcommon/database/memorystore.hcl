locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-memorystore"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  region     = local.region_vars.locals.gcp_region
  name       = "memorystore"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # display_name = null
  # tier = "STANDARD_HA"
  # memory_size_gb = 1
  # redis_version = null
  # connect_mode = null
  # read_replicas_mode = "READ_REPLICAS_DISABLED"
  # replica_count = null
  # authorized_network = null
  # enable_apis = true
  # location_id = null
  # alternative_location_id = null
  # redis_configs = {}
  # reserved_ip_range = null
  # secondary_ip_range = null
  # labels = null
  # auth_enabled = false
  # transit_encryption_mode = "SERVER_AUTHENTICATION"
  # maintenance_policy = null
  # customer_managed_key = null
  # persistence_config = null
  # naming_context = {}
}
