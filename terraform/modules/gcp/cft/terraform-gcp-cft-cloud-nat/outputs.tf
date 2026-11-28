output "name" {
  value       = one(module.resource[*].name)
  description = "Name of the Cloud NAT"
}

output "nat_ip_allocate_option" {
  value       = one(module.resource[*].nat_ip_allocate_option)
  description = "NAT IP allocation mode"
}

output "region" {
  value       = one(module.resource[*].region)
  description = "Cloud NAT region"
}

output "router_name" {
  value       = one(module.resource[*].router_name)
  description = "Cloud NAT router name"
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
