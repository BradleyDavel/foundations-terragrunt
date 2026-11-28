mock_provider "azurerm" {
  override_during = plan
  mock_resource "azurerm_virtual_wan" {
    defaults = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualWans/example" }
  }
  mock_resource "azurerm_virtual_hub" {
    defaults = {
      id                     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualHubs/example"
      default_route_table_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualHubs/example/hubRouteTables/defaultRouteTable"
    }
  }
  mock_resource "azurerm_virtual_hub_route_table" {
    defaults = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualHubs/example/hubRouteTables/isolated-spokes" }
  }
}

run "workloads_learn_only_shared_routes" {
  # Mocked apply resolves the provider's computed connection routing blocks.
  command = apply
  variables {
    name                = "hub"
    resource_group_name = "example"
    location            = "uksouth"
    hub_address_prefix  = "10.48.0.0/23"
    connections = {
      shared     = { virtual_network_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualNetworks/shared", shared = true }
      preprod    = { virtual_network_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualNetworks/preprod" }
      production = { virtual_network_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example/providers/Microsoft.Network/virtualNetworks/production" }
    }
  }
  assert {
    condition = alltrue([for key in ["preprod", "production"] :
      output.connections[key].routing[0].associated_route_table_id == output.isolated_route_table_id &&
      toset(output.connections[key].routing[0].propagated_route_table[0].route_table_ids) == toset([output.default_route_table_id]) &&
      length(output.connections[key].routing[0].propagated_route_table[0].labels) == 0
    ])
    error_message = "Workloads must use the isolated table and must not propagate their prefixes into it."
  }
  assert {
    condition     = toset(output.connections.shared.routing[0].propagated_route_table[0].route_table_ids) == toset([output.default_route_table_id, output.isolated_route_table_id])
    error_message = "Shared prefixes must be available to both routing domains."
  }
}
