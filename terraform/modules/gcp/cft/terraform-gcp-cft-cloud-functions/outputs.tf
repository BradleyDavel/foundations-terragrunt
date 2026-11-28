output "function_uri" {
  value       = one(module.resource[*].function_uri)
  description = "URI of the Cloud Function (Gen 2)"
}

output "function_name" {
  value       = one(module.resource[*].function_name)
  description = "Name of the Cloud Function (Gen 2)"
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
