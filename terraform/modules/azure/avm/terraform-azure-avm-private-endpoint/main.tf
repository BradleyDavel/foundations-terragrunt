module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 64
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                                     = "./upstream"
  count                                      = module.label.enabled ? 1 : 0
  location                                   = var.location
  name                                       = module.label.id
  network_interface_name                     = var.network_interface_name
  private_connection_resource_id             = var.private_connection_resource_id
  resource_group_name                        = var.resource_group_name
  subnet_resource_id                         = var.subnet_resource_id
  application_security_group_association_ids = var.application_security_group_association_ids
  enable_telemetry                           = var.enable_telemetry
  ip_configurations                          = var.ip_configurations
  lock                                       = var.lock
  private_dns_zone_group_name                = var.private_dns_zone_group_name
  private_dns_zone_resource_ids              = var.private_dns_zone_resource_ids
  private_service_connection_name            = var.private_service_connection_name
  role_assignments                           = var.role_assignments
  subresource_names                          = var.subresource_names
  tags                                       = module.label.tags
}
