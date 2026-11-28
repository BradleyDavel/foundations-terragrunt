module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 60
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source                                  = "./upstream"
  count                                   = module.label.enabled ? 1 : 0
  sku_name                                = var.sku_name
  access_policy_assignments               = var.access_policy_assignments
  customer_managed_key_encryption         = var.customer_managed_key_encryption
  high_availability                       = var.high_availability
  zones                                   = var.zones
  managed_identities                      = var.managed_identities
  clustering_policy                       = var.clustering_policy
  enable_non_ssl_port                     = var.enable_non_ssl_port
  eviction_policy                         = var.eviction_policy
  minimum_tls_version                     = var.minimum_tls_version
  public_network_access                   = var.public_network_access
  redis_modules                           = var.redis_modules
  timeouts                                = var.timeouts
  location                                = var.location
  name                                    = module.label.id
  parent_id                               = var.parent_id
  enable_telemetry                        = var.enable_telemetry
  lock                                    = var.lock
  private_endpoints                       = var.private_endpoints
  private_endpoints_manage_dns_zone_group = var.private_endpoints_manage_dns_zone_group
  role_assignments                        = var.role_assignments
  tags                                    = module.label.tags
}
