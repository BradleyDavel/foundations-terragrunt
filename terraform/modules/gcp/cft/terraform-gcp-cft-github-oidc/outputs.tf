output "pool_name" {
  value       = one(module.resource[*].pool_name)
  description = "Pool name"
}

output "provider_name" {
  value       = one(module.resource[*].provider_name)
  description = "Provider name"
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
