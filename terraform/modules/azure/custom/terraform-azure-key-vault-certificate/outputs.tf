output "id" {
  value = try(module.resource[0].id, null)
}

output "secret_id" {
  value = try(module.resource[0].secret_id, null)
}

output "versionless_secret_id" {
  value = try(module.resource[0].versionless_secret_id, null)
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
