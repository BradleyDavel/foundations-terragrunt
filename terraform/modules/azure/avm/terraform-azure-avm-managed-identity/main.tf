module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 128
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                         = "./upstream"
  count                          = module.label.enabled ? 1 : 0
  location                       = var.location
  name                           = module.label.id
  resource_group_name            = var.resource_group_name
  enable_telemetry               = var.enable_telemetry
  federated_identity_credentials = var.federated_identity_credentials
  isolation_scope                = var.isolation_scope
  lock                           = var.lock
  outbound_role_assignments      = var.outbound_role_assignments
  tags                           = module.label.tags
}
