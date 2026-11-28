module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 44
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source                                  = "./upstream"
  count                                   = module.label.enabled ? 1 : 0
  ip_range_filter                         = var.ip_range_filter
  minimal_tls_version                     = var.minimal_tls_version
  network_acl_bypass_for_azure_services   = var.network_acl_bypass_for_azure_services
  network_acl_bypass_resource_ids         = var.network_acl_bypass_resource_ids
  public_network_access_enabled           = var.public_network_access_enabled
  virtual_network_rules                   = var.virtual_network_rules
  access_key_metadata_writes_enabled      = var.access_key_metadata_writes_enabled
  analytical_storage_config               = var.analytical_storage_config
  analytical_storage_enabled              = var.analytical_storage_enabled
  automatic_failover_enabled              = var.automatic_failover_enabled
  backup                                  = var.backup
  burst_capacity_enabled                  = var.burst_capacity_enabled
  capabilities                            = var.capabilities
  capacity                                = var.capacity
  consistency_policy                      = var.consistency_policy
  cors_rule                               = var.cors_rule
  free_tier_enabled                       = var.free_tier_enabled
  geo_locations                           = var.geo_locations
  local_authentication_disabled           = var.local_authentication_disabled
  multiple_write_locations_enabled        = var.multiple_write_locations_enabled
  partition_merge_enabled                 = var.partition_merge_enabled
  customer_managed_key                    = var.customer_managed_key
  diagnostic_settings                     = var.diagnostic_settings
  gremlin_databases                       = var.gremlin_databases
  lock                                    = var.lock
  managed_identities                      = var.managed_identities
  mongo_databases                         = var.mongo_databases
  mongo_server_version                    = var.mongo_server_version
  private_endpoints                       = var.private_endpoints
  private_endpoints_manage_dns_zone_group = var.private_endpoints_manage_dns_zone_group
  role_assignments                        = var.role_assignments
  sql_databases                           = var.sql_databases
  sql_dedicated_gateway                   = var.sql_dedicated_gateway
  tags                                    = module.label.tags
  enable_telemetry                        = var.enable_telemetry
  location                                = var.location
  name                                    = module.label.id
  resource_group_name                     = var.resource_group_name
}
