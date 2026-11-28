output "topic" {
  value       = one(module.resource[*].topic)
  description = "The name of the Pub/Sub topic"
}

output "topic_labels" {
  value       = one(module.resource[*].topic_labels)
  description = "Labels assigned to the Pub/Sub topic"
}

output "id" {
  value       = one(module.resource[*].id)
  description = "The ID of the Pub/Sub topic"
}

output "uri" {
  value       = one(module.resource[*].uri)
  description = "The URI of the Pub/Sub topic"
}

output "subscription_names" {
  value       = one(module.resource[*].subscription_names)
  description = "The name list of Pub/Sub subscriptions"
}

output "subscription_paths" {
  value       = one(module.resource[*].subscription_paths)
  description = "The path list of Pub/Sub subscriptions"
}

output "env_vars" {
  value       = one(module.resource[*].env_vars)
  description = "Map of pull subscription IDs, keyed by project_subscription name for environment variables."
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
