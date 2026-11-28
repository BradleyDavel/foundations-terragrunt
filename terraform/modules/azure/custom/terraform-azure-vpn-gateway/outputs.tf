output "gateway" {
  value = try(module.resource[0].gateway, null)
}

output "id" {
  value = try(module.resource[0].id, null)
}

output "site_ids" {
  value = try(module.resource[0].site_ids, null)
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
