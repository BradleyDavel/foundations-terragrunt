output "router" {
  value       = one(module.resource[*].router)
  description = "Created Router"
}

output "nat" {
  value       = one(module.resource[*].nat)
  description = "Created NATs"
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
