module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source                                  = "./upstream"
  count                                   = module.label.enabled ? 1 : 0
  databases                               = var.databases
  firewall_rules                          = var.firewall_rules
  administrator_login                     = var.administrator_login
  administrator_password                  = var.administrator_password
  administrator_password_wo               = var.administrator_password_wo
  administrator_password_wo_version       = var.administrator_password_wo_version
  authentication                          = var.authentication
  auto_grow_enabled                       = var.auto_grow_enabled
  backup_retention_days                   = var.backup_retention_days
  create_mode                             = var.create_mode
  delegated_subnet_id                     = var.delegated_subnet_id
  geo_redundant_backup_enabled            = var.geo_redundant_backup_enabled
  high_availability                       = var.high_availability
  maintenance_window                      = var.maintenance_window
  point_in_time_restore_time_in_utc       = var.point_in_time_restore_time_in_utc
  private_dns_zone_id                     = var.private_dns_zone_id
  public_network_access_enabled           = var.public_network_access_enabled
  replication_role                        = var.replication_role
  server_version                          = var.server_version
  sku_name                                = var.sku_name
  source_server_id                        = var.source_server_id
  storage_mb                              = var.storage_mb
  storage_tier                            = var.storage_tier
  timeouts                                = var.timeouts
  zone                                    = var.zone
  location                                = var.location
  name                                    = module.label.id
  resource_group_name                     = var.resource_group_name
  ad_administrator                        = var.ad_administrator
  customer_managed_key                    = var.customer_managed_key
  diagnostic_settings                     = var.diagnostic_settings
  enable_telemetry                        = var.enable_telemetry
  lock                                    = var.lock
  managed_identities                      = var.managed_identities
  private_endpoints                       = var.private_endpoints
  private_endpoints_manage_dns_zone_group = var.private_endpoints_manage_dns_zone_group
  role_assignments                        = var.role_assignments
  server_configuration                    = var.server_configuration
  tags                                    = module.label.tags
  virtual_endpoint                        = var.virtual_endpoint
}
