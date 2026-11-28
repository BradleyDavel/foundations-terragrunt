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
  arm_role_receivers           = var.arm_role_receivers
  automation_runbook_receivers = var.automation_runbook_receivers
  azure_app_push_receivers     = var.azure_app_push_receivers
  azure_function_receivers     = var.azure_function_receivers
  email_receivers              = var.email_receivers
  event_hub_receivers          = var.event_hub_receivers
  itsm_receivers               = var.itsm_receivers
  logic_app_receivers          = var.logic_app_receivers
  sms_receivers                = var.sms_receivers
  voice_receivers              = var.voice_receivers
  webhook_receivers            = var.webhook_receivers
  location                     = var.location
  name                         = module.label.id
  parent_id                    = var.parent_id
  short_name                   = var.short_name
  enable_telemetry             = var.enable_telemetry
  enabled                      = var.enabled
  ignore_body_changes          = var.ignore_body_changes
  lock                         = var.lock
  resource_types               = var.resource_types
  retry                        = var.retry
  role_assignments             = var.role_assignments
  tags                         = module.label.tags
  timeouts                     = var.timeouts
}
