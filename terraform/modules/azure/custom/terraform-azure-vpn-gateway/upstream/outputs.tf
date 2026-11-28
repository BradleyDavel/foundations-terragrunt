output "gateway" {
  value = azurerm_vpn_gateway.this
}

output "id" {
  value = azurerm_vpn_gateway.this.id
}

output "site_ids" {
  value = { for name, site in azurerm_vpn_site.this : name => site.id }
}

