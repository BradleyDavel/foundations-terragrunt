module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 50
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source                                  = "./upstream"
  count                                   = module.label.enabled ? 1 : 0
  location                                = var.location
  name                                    = module.label.id
  publisher_email                         = var.publisher_email
  resource_group_name                     = var.resource_group_name
  additional_location                     = var.additional_location
  api_version_sets                        = var.api_version_sets
  apis                                    = var.apis
  backends                                = var.backends
  certificate                             = var.certificate
  client_certificate_enabled              = var.client_certificate_enabled
  delegation                              = var.delegation
  diagnostic_settings                     = var.diagnostic_settings
  enable_telemetry                        = var.enable_telemetry
  gateway_disabled                        = var.gateway_disabled
  hostname_configuration                  = var.hostname_configuration
  lock                                    = var.lock
  managed_identities                      = var.managed_identities
  min_api_version                         = var.min_api_version
  named_values                            = var.named_values
  notification_sender_email               = var.notification_sender_email
  policy                                  = var.policy
  private_endpoints                       = var.private_endpoints
  private_endpoints_manage_dns_zone_group = var.private_endpoints_manage_dns_zone_group
  products                                = var.products
  protocols                               = var.protocols
  public_ip_address_id                    = var.public_ip_address_id
  public_network_access_enabled           = var.public_network_access_enabled
  publisher_name                          = var.publisher_name
  role_assignments                        = var.role_assignments
  security                                = var.security
  sign_in                                 = var.sign_in
  sign_up                                 = var.sign_up
  sku_name                                = var.sku_name
  subscriptions                           = var.subscriptions
  tags                                    = module.label.tags
  tenant_access                           = var.tenant_access
  virtual_network_subnet_id               = var.virtual_network_subnet_id
  virtual_network_type                    = var.virtual_network_type
  zones                                   = var.zones
}
