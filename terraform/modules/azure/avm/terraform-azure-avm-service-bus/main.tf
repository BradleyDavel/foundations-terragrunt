module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 50
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source                                  = "./upstream"
  count                                   = module.label.enabled ? 1 : 0
  customer_managed_key                    = var.customer_managed_key
  infrastructure_encryption_enabled       = var.infrastructure_encryption_enabled
  diagnostic_settings                     = var.diagnostic_settings
  lock                                    = var.lock
  managed_identities                      = var.managed_identities
  network_rule_config                     = var.network_rule_config
  public_network_access_enabled           = var.public_network_access_enabled
  private_endpoints                       = var.private_endpoints
  private_endpoints_manage_dns_zone_group = var.private_endpoints_manage_dns_zone_group
  queues                                  = var.queues
  role_assignments                        = var.role_assignments
  tags                                    = module.label.tags
  enable_telemetry                        = var.enable_telemetry
  location                                = var.location
  name                                    = module.label.id
  resource_group_name                     = var.resource_group_name
  authorization_rules                     = var.authorization_rules
  capacity                                = var.capacity
  local_auth_enabled                      = var.local_auth_enabled
  minimum_tls_version                     = var.minimum_tls_version
  premium_messaging_partitions            = var.premium_messaging_partitions
  sku                                     = var.sku
  timeouts                                = var.timeouts
  topics                                  = var.topics
}
