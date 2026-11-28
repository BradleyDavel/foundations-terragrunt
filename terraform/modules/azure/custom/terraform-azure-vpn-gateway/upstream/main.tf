resource "azurerm_vpn_gateway" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  virtual_hub_id      = var.virtual_hub_id
  scale_unit          = var.scale_unit
  tags                = var.tags
}
resource "azurerm_vpn_site" "this" {
  for_each            = var.sites
  name                = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  virtual_wan_id      = var.virtual_wan_id
  address_cidrs       = each.value.address_cidrs
  link {
    name       = each.key
    ip_address = each.value.ip_address
    dynamic "bgp" {
      for_each = each.value.bgp == null ? [] : [each.value.bgp]
      content {
        asn             = bgp.value.asn
        peering_address = bgp.value.peering_address
      }
    }
  }
  tags = var.tags
}
resource "azurerm_vpn_gateway_connection" "this" {
  for_each           = var.sites
  name               = each.key
  vpn_gateway_id     = azurerm_vpn_gateway.this.id
  remote_vpn_site_id = azurerm_vpn_site.this[each.key].id
  dynamic "routing" {
    for_each = var.routing == null ? [] : [var.routing]
    content {
      associated_route_table = routing.value.associated_route_table
      propagated_route_table {
        labels          = []
        route_table_ids = routing.value.propagated_route_table_ids
      }
    }
  }
  vpn_link {
    name             = each.key
    vpn_site_link_id = one(azurerm_vpn_site.this[each.key].link).id
    bgp_enabled      = each.value.bgp != null
    shared_key       = var.shared_keys[each.key]
  }
}
