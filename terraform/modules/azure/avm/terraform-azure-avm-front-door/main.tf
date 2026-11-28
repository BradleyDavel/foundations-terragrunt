module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 260
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                       = "./upstream"
  count                        = module.label.enabled ? 1 : 0
  location                     = var.location
  name                         = module.label.id
  resource_group_name          = var.resource_group_name
  cdn_endpoint_custom_domains  = var.cdn_endpoint_custom_domains
  cdn_endpoints                = var.cdn_endpoints
  diagnostic_settings          = var.diagnostic_settings
  enable_telemetry             = var.enable_telemetry
  front_door_custom_domains    = var.front_door_custom_domains
  front_door_endpoints         = var.front_door_endpoints
  front_door_firewall_policies = var.front_door_firewall_policies
  front_door_origin_groups     = var.front_door_origin_groups
  front_door_origins           = var.front_door_origins
  front_door_routes            = var.front_door_routes
  front_door_rule_sets         = var.front_door_rule_sets
  front_door_rules             = var.front_door_rules
  front_door_secrets           = var.front_door_secrets
  front_door_security_policies = var.front_door_security_policies
  lock                         = var.lock
  managed_identities           = var.managed_identities
  metric_alerts                = var.metric_alerts
  response_timeout_seconds     = var.response_timeout_seconds
  role_assignments             = var.role_assignments
  sku                          = var.sku
  tags                         = module.label.tags
}
