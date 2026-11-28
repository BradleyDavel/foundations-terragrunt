resource "azurerm_communication_service" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  data_location       = var.data_location
  tags                = var.tags
}
resource "azurerm_communication_service_email_domain_association" "this" {
  count                    = var.email_domain_id == null ? 0 : 1
  communication_service_id = azurerm_communication_service.this.id
  email_service_domain_id  = var.email_domain_id
}
