locals {
  base_source_url = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-container-app"
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  name                                  = "application"
  location                              = local.region_vars.locals.azure_region
  resource_group_name                   = "<resource-group-name>"
  container_app_environment_resource_id = "<container-app-environment-resource-id>"

  template = {
    min_replicas = 1
    max_replicas = 3
    containers = [{
      name   = "application"
      image  = "<container-image>"
      cpu    = 0.25
      memory = "0.5Gi"
    }]
  }

  # Optional inputs retain module defaults; root.hcl supplies context.
  # auth_configs = {}
  # dapr = null
  # enable_telemetry = true
  # identity_settings = null
  # ingress = null
  # kind = null
  # lock = null
  # managed_identities = {}
  # max_inactive_revisions = 0
  # registries = null
  # resource_group_id = null
  # retry = null
  # revision_mode = "Single"
  # role_assignments = {}
  # runtime = null
  # secrets = null
  # service = null
  # tags = null
  # timeouts = null
  # workload_profile_name = null
  # context = {}
}
