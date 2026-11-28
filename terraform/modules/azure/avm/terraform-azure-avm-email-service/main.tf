module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                                              = "./upstream"
  count                                               = module.label.enabled ? 1 : 0
  data_location                                       = var.data_location
  location                                            = var.location
  name                                                = module.label.id
  parent_id                                           = var.parent_id
  email_communication_service_domain_sender_usernames = var.email_communication_service_domain_sender_usernames
  email_communication_service_domains                 = var.email_communication_service_domains
  enable_telemetry                                    = var.enable_telemetry
  ignore_body_changes                                 = var.ignore_body_changes
  lock                                                = var.lock
  resource_types                                      = var.resource_types
  retry                                               = var.retry
  role_assignments                                    = var.role_assignments
  tags                                                = module.label.tags
  timeouts                                            = var.timeouts
}
