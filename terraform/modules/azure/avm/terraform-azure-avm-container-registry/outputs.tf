output "admin_password" {
  value     = try(module.resource[0].admin_password, null)
  sensitive = true
}

output "admin_username" {
  value     = try(module.resource[0].admin_username, null)
  sensitive = true
}

output "cache_rules" {
  value = try(module.resource[0].cache_rules, null)
}

output "credential_sets" {
  value = try(module.resource[0].credential_sets, null)
}

output "data_endpoint_host_names" {
  value = try(module.resource[0].data_endpoint_host_names, null)
}

output "login_server" {
  value = try(module.resource[0].login_server, null)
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

output "scope_maps" {
  value     = try(module.resource[0].scope_maps, null)
  sensitive = true
}

output "system_assigned_mi_principal_id" {
  value = try(module.resource[0].system_assigned_mi_principal_id, null)
}

output "system_assigned_mi_tenant_id" {
  value = try(module.resource[0].system_assigned_mi_tenant_id, null)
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
