output "public_ip_addresses" {
  value = try(module.resource[0].public_ip_addresses, null)
}

output "default_predefined_ssl_policy" {
  value = try(module.resource[0].default_predefined_ssl_policy, null)
}

output "identity_principal_id" {
  value = try(module.resource[0].identity_principal_id, null)
}

output "identity_tenant_id" {
  value = try(module.resource[0].identity_tenant_id, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "operational_state" {
  value = try(module.resource[0].operational_state, null)
}

output "private_endpoint_connections" {
  value = try(module.resource[0].private_endpoint_connections, null)
}

output "provisioning_state" {
  value = try(module.resource[0].provisioning_state, null)
}

output "resource_guid" {
  value = try(module.resource[0].resource_guid, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "type" {
  value = try(module.resource[0].type, null)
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
