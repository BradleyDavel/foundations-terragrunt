output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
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
