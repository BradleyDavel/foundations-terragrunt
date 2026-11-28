output "keys" {
  value = try(module.resource[0].keys, null)
}

output "keys_resource_ids" {
  value = try(module.resource[0].keys_resource_ids, null)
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

output "secrets" {
  value = try(module.resource[0].secrets, null)
}

output "secrets_resource_ids" {
  value = try(module.resource[0].secrets_resource_ids, null)
}

output "uri" {
  value = try(module.resource[0].uri, null)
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
