output "name" {
  value = try(module.resource[0].name, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "security_rules" {
  value = try(module.resource[0].security_rules, null)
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
