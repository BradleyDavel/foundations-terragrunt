output "database_name" {
  value     = try(module.resource[0].database_name, null)
  sensitive = true
}

output "database_resource_ids" {
  value = try(module.resource[0].database_resource_ids, null)
}

output "fqdn" {
  value = try(module.resource[0].fqdn, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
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
