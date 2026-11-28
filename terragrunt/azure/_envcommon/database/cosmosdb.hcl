locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-cosmosdb"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "cosmosdb"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # ip_range_filter = []
  # minimal_tls_version = "Tls12"
  # network_acl_bypass_for_azure_services = false
  # network_acl_bypass_resource_ids = []
  # public_network_access_enabled = false
  # virtual_network_rules = []
  # access_key_metadata_writes_enabled = false
  # analytical_storage_config = null
  # analytical_storage_enabled = false
  # automatic_failover_enabled = true
  # backup = {}
  # burst_capacity_enabled = false
  # capabilities = []
  # capacity = {}
  # consistency_policy = {}
  # cors_rule = null
  # free_tier_enabled = false
  # geo_locations = null
  # local_authentication_disabled = true
  # multiple_write_locations_enabled = false
  # partition_merge_enabled = false
  # customer_managed_key = null
  # diagnostic_settings = {}
  # gremlin_databases = {}
  # lock = null
  # managed_identities = {}
  # mongo_databases = {}
  # mongo_server_version = "3.6"
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # role_assignments = {}
  # sql_databases = {}
  # sql_dedicated_gateway = null
  # tags = null
  # enable_telemetry = true
  # context = {}
}
