module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 80
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                           = "./upstream"
  count                            = module.label.enabled ? 1 : 0
  location                         = var.location
  name                             = module.label.id
  parent_id                        = var.parent_id
  diagnostic_settings              = var.diagnostic_settings
  enable_telemetry                 = var.enable_telemetry
  idle_timeout_in_minutes          = var.idle_timeout_in_minutes
  lock                             = var.lock
  public_ip_configuration          = var.public_ip_configuration
  public_ip_prefix_resource_ids    = var.public_ip_prefix_resource_ids
  public_ip_prefix_v6_resource_ids = var.public_ip_prefix_v6_resource_ids
  public_ip_resource_ids           = var.public_ip_resource_ids
  public_ip_v6_resource_ids        = var.public_ip_v6_resource_ids
  public_ips                       = var.public_ips
  role_assignments                 = var.role_assignments
  sku_name                         = var.sku_name
  tags                             = module.label.tags
  timeouts                         = var.timeouts
  zones                            = var.zones
}
