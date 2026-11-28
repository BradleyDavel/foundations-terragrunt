output "isolated_route_table_id" {
  value = azurerm_virtual_hub_route_table.isolated.id
}

output "connections" {
  value = azurerm_virtual_hub_connection.this
}

output "id" {
  value = azurerm_virtual_wan.this.id
}

output "hub_id" {
  value = azurerm_virtual_hub.this.id
}

output "default_route_table_id" {
  value = azurerm_virtual_hub.this.default_route_table_id
}

