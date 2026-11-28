output "artifact_id" {
  value       = one(module.resource[*].artifact_id)
  description = "an identifier for the resource"
}

output "artifact_name" {
  value       = one(module.resource[*].artifact_name)
  description = "an identifier for the resource"
}

output "create_time" {
  value       = one(module.resource[*].create_time)
  description = "The time when the repository was created."
}

output "update_time" {
  value       = one(module.resource[*].update_time)
  description = "The time when the repository was last updated."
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
