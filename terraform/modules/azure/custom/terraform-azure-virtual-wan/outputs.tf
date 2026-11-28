output "isolated_route_table_id" {
  value = try(module.resource[0].isolated_route_table_id, null)
}

output "connections" {
  value = try(module.resource[0].connections, {})
}

output "id" {
  value = try(module.resource[0].id, null)
}

output "hub_id" {
  value = try(module.resource[0].hub_id, null)
}

output "default_route_table_id" {
  value = try(module.resource[0].default_route_table_id, null)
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
