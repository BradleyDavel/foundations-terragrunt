locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-postgresql"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "postgres"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # databases = {}
  # firewall_rules = {
  # rule1 = {
  # name             = "AllowAllFireWallRule"
  # end_ip_address   = "255.255.255.255"
  # start_ip_address = "0.0.0.0"
  # }
  # }
  # administrator_login = null
  # administrator_password = null
  # administrator_password_wo = null
  # administrator_password_wo_version = null
  # authentication = null
  # auto_grow_enabled = null
  # backup_retention_days = null
  # create_mode = null
  # delegated_subnet_id = null
  # geo_redundant_backup_enabled = null
  # high_availability = {
  # mode = "ZoneRedundant"
  # }
  # maintenance_window = {
  # day_of_week  = "0"
  # start_hour   = 0
  # start_minute = 0
  # }
  # point_in_time_restore_time_in_utc = null
  # private_dns_zone_id = null
  # public_network_access_enabled = false
  # replication_role = null
  # server_version = null
  # sku_name = null
  # source_server_id = null
  # storage_mb = null
  # storage_tier = null
  # timeouts = null
  # zone = null
  # ad_administrator = {}
  # customer_managed_key = null
  # diagnostic_settings = {}
  # enable_telemetry = true
  # lock = null
  # managed_identities = {}
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # role_assignments = {}
  # server_configuration = {}
  # tags = null
  # virtual_endpoint = {}
  # context = {}
}
