output "domain_from_sender_domains" {
  value = try(module.resource[0].domain_from_sender_domains, null)
}

output "domain_mail_from_sender_domains" {
  value = try(module.resource[0].domain_mail_from_sender_domains, null)
}

output "domain_resource_ids" {
  value = try(module.resource[0].domain_resource_ids, null)
}

output "domain_sender_username_resource_ids" {
  value = try(module.resource[0].domain_sender_username_resource_ids, null)
}

output "domain_verification_records" {
  value = try(module.resource[0].domain_verification_records, null)
}

output "domain_verification_states" {
  value = try(module.resource[0].domain_verification_states, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_in_azurerm_schema" {
  value = try(module.resource[0].resource_in_azurerm_schema, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}
