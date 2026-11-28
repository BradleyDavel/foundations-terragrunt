locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-service-plan"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  os_type   = "Linux"
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "plan"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # app_service_environment_id = null
  # async_scaling_enabled = null
  # diagnostic_settings = {}
  # enable_telemetry = true
  # install_scripts = null
  # lock = null
  # managed_identities = {}
  # maximum_elastic_worker_count = 3
  # per_site_scaling_enabled = false
  # plan_default_identity = null
  # premium_plan_auto_scale_enabled = false
  # rdp_enabled = null
  # registry_adapters = null
  # retry = null
  # role_assignments = {}
  # server_farm_resource_type = "Microsoft.Web/serverfarms@2025-03-01"
  # sku_name = "P1v2" # P1v2 is the minimum SKU for zone redundancy
  # storage_mounts = null
  # tags = null
  # timeouts = null
  # virtual_network_subnet_id = null
  # worker_count = 3
  # zone_balancing_enabled = true
  # context = {}
}
