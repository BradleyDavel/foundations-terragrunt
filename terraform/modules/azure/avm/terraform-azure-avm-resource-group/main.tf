module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 90
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source             = "./upstream"
  count              = module.label.enabled ? 1 : 0
  location           = var.location
  name               = module.label.id
  enable_telemetry   = var.enable_telemetry
  ignore_tag_changes = var.ignore_tag_changes
  lock               = var.lock
  managed_by         = var.managed_by
  retry              = var.retry
  role_assignments   = var.role_assignments
  tags               = module.label.tags
  timeouts           = var.timeouts
}
