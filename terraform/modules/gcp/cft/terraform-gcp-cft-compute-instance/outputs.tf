output "instances_self_links" {
  value       = one(module.resource[*].instances_self_links)
  description = "List of self-links for compute instances"
}

output "instances_details" {
  value       = one(module.resource[*].instances_details)
  description = "List of all details for compute instances"
  sensitive   = true
}

output "available_zones" {
  value       = one(module.resource[*].available_zones)
  description = "List of available zones in region"
}

output "service_account_email" {
  value       = one(module.resource[*].service_account_email)
  description = "The service account email associated with the instances."
}

output "instance_name" {
  value       = one(module.resource[*].instance_name)
  description = "The name of the first compute instance."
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
