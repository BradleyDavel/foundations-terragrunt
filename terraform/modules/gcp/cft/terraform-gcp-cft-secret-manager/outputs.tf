output "secret_names" {
  value       = one(module.resource[*].secret_names)
  description = "The name list of Secrets"
}

output "secret_versions" {
  value       = one(module.resource[*].secret_versions)
  description = "The name list of Secret Versions"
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
