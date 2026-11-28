output "containers" {
  value = try(module.resource[0].containers, null)
}

output "data_lake_gen2_filesystems" {
  value = try(module.resource[0].data_lake_gen2_filesystems, null)
}

output "fqdn" {
  value = try(module.resource[0].fqdn, null)
}

output "local_users" {
  value     = try(module.resource[0].local_users, null)
  sensitive = true
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "queues" {
  value = try(module.resource[0].queues, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "shares" {
  value = try(module.resource[0].shares, null)
}

output "tables" {
  value = try(module.resource[0].tables, null)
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
