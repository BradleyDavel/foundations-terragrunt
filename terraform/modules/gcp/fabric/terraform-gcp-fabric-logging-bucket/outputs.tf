output "id" {
  value       = one(module.resource[*].id)
  description = "Fully qualified logging bucket id."
}

output "view_ids" {
  value       = one(module.resource[*].view_ids)
  description = "The automatic and user-created views in this bucket."
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.enabled ? local.resource_name : null
}

output "label_tags" {
  description = "GCP metadata labels; these are distinct from Compute Engine network tags."
  value       = module.label.labels
}
