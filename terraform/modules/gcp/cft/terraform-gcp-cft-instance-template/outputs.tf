output "self_link_unique" {
  value       = one(module.resource[*].self_link_unique)
  description = "Unique self-link of instance template (recommended output to use instead of self_link)"
}

output "self_link" {
  value       = one(module.resource[*].self_link)
  description = "Self-link of instance template"
}

output "name" {
  value       = one(module.resource[*].name)
  description = "Name of instance template"
}

output "tags" {
  value       = one(module.resource[*].tags)
  description = "Tags that will be associated with instance(s)"
}

output "service_account_info" {
  value       = one(module.resource[*].service_account_info)
  description = "Service account id and email"
}

output "network_interface_details" {
  value       = one(module.resource[*].network_interface_details)
  description = "The names and VLAN tags of the template interfaces."
  # Extracts the name (e.g., nic0.10) and VLAN ID for every interface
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
