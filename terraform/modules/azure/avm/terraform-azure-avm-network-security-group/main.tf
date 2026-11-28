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
  source              = "./upstream"
  count               = module.label.enabled ? 1 : 0
  security_rules      = var.security_rules
  location            = var.location
  name                = module.label.id
  parent_id           = var.parent_id
  diagnostic_settings = var.diagnostic_settings
  enable_telemetry    = var.enable_telemetry
  ignore_body_changes = var.ignore_body_changes
  lock                = var.lock
  resource_types      = var.resource_types
  retry               = var.retry
  role_assignments    = var.role_assignments
  tags                = module.label.tags
  timeouts            = var.timeouts
}
