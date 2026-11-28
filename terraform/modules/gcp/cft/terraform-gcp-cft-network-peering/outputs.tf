output "local_network_peering" {
  value       = one(module.resource[*].local_network_peering)
  description = "Network peering resource."
}

output "peer_network_peering" {
  value       = one(module.resource[*].peer_network_peering)
  description = "Peer network peering resource."
}

output "complete" {
  value       = one(module.resource[*].complete)
  description = "Output to be used as a module dependency."
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  description = "GCP metadata labels; these are distinct from Compute Engine network tags."
  value       = module.label.labels
}
