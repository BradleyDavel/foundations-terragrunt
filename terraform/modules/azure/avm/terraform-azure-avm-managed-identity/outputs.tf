output "client_id" {
  value = try(module.resource[0].client_id, null)
}

output "principal_id" {
  value = try(module.resource[0].principal_id, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_name" {
  value = try(module.resource[0].resource_name, null)
}

output "tenant_id" {
  value = try(module.resource[0].tenant_id, null)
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
