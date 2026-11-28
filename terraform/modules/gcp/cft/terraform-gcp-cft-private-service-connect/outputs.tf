output "private_service_connect_name" {
  value       = one(module.resource[*].private_service_connect_name)
  description = "Private service connect name"
}

output "private_service_connect_ip" {
  value       = one(module.resource[*].private_service_connect_ip)
  description = "Private service connect ip"
}

output "global_address_id" {
  value       = one(module.resource[*].global_address_id)
  description = "An identifier for the global address created for the private service connect with format `projects/{{project}}/global/addresses/{{name}}`"
}

output "forwarding_rule_name" {
  value       = one(module.resource[*].forwarding_rule_name)
  description = "Forwarding rule resource name."
}

output "forwarding_rule_target" {
  value       = one(module.resource[*].forwarding_rule_target)
  description = "Target resource to receive the matched traffic. Only `all-apis` and `vpc-sc` are valid."
}

output "dns_zone_googleapis_name" {
  value       = one(module.resource[*].dns_zone_googleapis_name)
  description = "Name for Managed DNS zone for GoogleAPIs"
}

output "dns_zone_gcr_name" {
  value       = one(module.resource[*].dns_zone_gcr_name)
  description = "Name for Managed DNS zone for GCR. Null if GCR DNS is disabled."
}

output "dns_zone_pkg_dev_name" {
  value       = one(module.resource[*].dns_zone_pkg_dev_name)
  description = "Name for Managed DNS zone for PKG_DEV"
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
