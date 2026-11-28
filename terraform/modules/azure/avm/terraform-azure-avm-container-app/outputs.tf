output "custom_domain_verification_id" {
  value     = try(module.resource[0].custom_domain_verification_id, null)
  sensitive = true
}

output "custom_domains" {
  value = try(module.resource[0].custom_domains, null)
}

output "environment_id" {
  value = try(module.resource[0].environment_id, null)
}

output "fqdn_url" {
  value = try(module.resource[0].fqdn_url, null)
}

output "identity" {
  value = try(module.resource[0].identity, null)
}

output "latest_ready_revision_name" {
  value = try(module.resource[0].latest_ready_revision_name, null)
}

output "latest_revision_fqdn" {
  value = try(module.resource[0].latest_revision_fqdn, null)
}

output "latest_revision_name" {
  value = try(module.resource[0].latest_revision_name, null)
}

output "location" {
  value = try(module.resource[0].location, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "outbound_ip_addresses" {
  value = try(module.resource[0].outbound_ip_addresses, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}

output "label_context" {
  value = module.label.context
}

