# Upstream: https://github.com/Azure/terraform-azurerm-avm-res-app-containerapp/tree/v0.10.0
# Commit: b09ef58beefc8c8a0840dd35f915c34f7bc4ebea
module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = coalesce(var.name, try(var.context.name, null), "container-app")
  tags            = coalesce(var.tags, {})
  id_length_limit = 32
}

module "resource" {
  source                                = "./upstream"
  count                                 = module.label.enabled ? 1 : 0
  container_app_environment_resource_id = var.container_app_environment_resource_id
  location                              = var.location
  name                                  = module.label.id
  resource_group_name                   = var.resource_group_name
  template                              = var.template
  auth_configs                          = var.auth_configs
  dapr                                  = var.dapr
  enable_telemetry                      = var.enable_telemetry
  identity_settings                     = var.identity_settings
  ingress                               = var.ingress
  kind                                  = var.kind
  lock                                  = var.lock
  managed_identities                    = var.managed_identities
  max_inactive_revisions                = var.max_inactive_revisions
  registries                            = var.registries
  resource_group_id                     = var.resource_group_id
  retry                                 = var.retry
  revision_mode                         = var.revision_mode
  role_assignments                      = var.role_assignments
  runtime                               = var.runtime
  secrets                               = var.secrets
  service                               = var.service
  tags                                  = module.label.tags
  timeouts                              = var.timeouts
  workload_profile_name                 = var.workload_profile_name
}
