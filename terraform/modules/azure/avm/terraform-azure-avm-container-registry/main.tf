module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 50
  delimiter       = ""
  include_tenant  = true
}

module "resource" {
  source                                       = "./upstream"
  count                                        = module.label.enabled ? 1 : 0
  cache_rules                                  = var.cache_rules
  credential_sets                              = var.credential_sets
  resource_types                               = var.resource_types
  retry                                        = var.retry
  timeouts                                     = var.timeouts
  admin_enabled                                = var.admin_enabled
  anonymous_pull_enabled                       = var.anonymous_pull_enabled
  azuread_authentication_as_arm_policy_enabled = var.azuread_authentication_as_arm_policy_enabled
  data_endpoint_enabled                        = var.data_endpoint_enabled
  export_policy_enabled                        = var.export_policy_enabled
  georeplications                              = var.georeplications
  network_rule_bypass_for_tasks_enabled        = var.network_rule_bypass_for_tasks_enabled
  network_rule_bypass_option                   = var.network_rule_bypass_option
  network_rule_set                             = var.network_rule_set
  public_network_access_enabled                = var.public_network_access_enabled
  quarantine_policy_enabled                    = var.quarantine_policy_enabled
  retention_policy_in_days                     = var.retention_policy_in_days
  role_assignment_mode                         = var.role_assignment_mode
  scope_maps                                   = var.scope_maps
  sku                                          = var.sku
  zone_redundancy_enabled                      = var.zone_redundancy_enabled
  location                                     = var.location
  name                                         = module.label.id
  resource_group_name                          = var.resource_group_name
  customer_managed_key                         = var.customer_managed_key
  diagnostic_settings                          = var.diagnostic_settings
  enable_telemetry                             = var.enable_telemetry
  enable_trust_policy                          = var.enable_trust_policy
  lock                                         = var.lock
  managed_identities                           = var.managed_identities
  private_endpoints                            = var.private_endpoints
  private_endpoints_inherit_lock               = var.private_endpoints_inherit_lock
  private_endpoints_manage_dns_zone_group      = var.private_endpoints_manage_dns_zone_group
  role_assignments                             = var.role_assignments
  tags                                         = module.label.tags
}
