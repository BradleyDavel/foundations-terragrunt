resource "azurerm_virtual_wan" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  type                = "Standard"
  tags                = var.tags
}
resource "azurerm_virtual_hub" "this" {
  name                = "${var.name}-hub"
  resource_group_name = var.resource_group_name
  location            = var.location
  virtual_wan_id      = azurerm_virtual_wan.this.id
  address_prefix      = var.hub_address_prefix
  sku                 = "Standard"
  tags                = var.tags
}
resource "azurerm_virtual_hub_route_table" "isolated" {
  name           = "isolated-spokes"
  virtual_hub_id = azurerm_virtual_hub.this.id
  labels         = ["isolated-spokes"]
}

resource "azurerm_virtual_hub_connection" "this" {
  for_each                  = var.connections
  name                      = each.key
  virtual_hub_id            = azurerm_virtual_hub.this.id
  remote_virtual_network_id = each.value.virtual_network_id
  routing {
    associated_route_table_id = each.value.shared ? azurerm_virtual_hub.this.default_route_table_id : azurerm_virtual_hub_route_table.isolated.id
    propagated_route_table {
      labels = []
      route_table_ids = each.value.shared ? [
        azurerm_virtual_hub.this.default_route_table_id,
        azurerm_virtual_hub_route_table.isolated.id,
      ] : [azurerm_virtual_hub.this.default_route_table_id]
    }
  }
}
