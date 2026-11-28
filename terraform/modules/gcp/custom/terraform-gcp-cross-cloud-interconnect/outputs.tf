output "id" {
  value = try(google_network_connectivity_transport.this[0].id, null)
}
output "generated_activation_key" {
  value     = try(google_network_connectivity_transport.this[0].generated_activation_key, null)
  sensitive = true
}
output "peering_network" {
  value = try(google_network_connectivity_transport.this[0].peering_network, null)
}
output "state" {
  value = try(google_network_connectivity_transport.this[0].state, null)
}
output "label_id" {
  value = module.label.id
}
output "label_tags" {
  value = module.label.labels
}
