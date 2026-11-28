output "database" {
  value = try(module.resource[0].database, null)
}

output "database_id" {
  value = try(module.resource[0].database_id, null)
}

output "hostname" {
  value = try(module.resource[0].hostname, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "redis_version" {
  value = try(module.resource[0].redis_version, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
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
