output "name" {
  value = try(module.resource[0].name, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "role_assignment_resource_ids" {
  value = try(module.resource[0].role_assignment_resource_ids, null)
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
