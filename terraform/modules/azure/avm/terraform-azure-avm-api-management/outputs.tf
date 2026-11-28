output "additional_locations" {
  value = try(module.resource[0].additional_locations, null)
}

output "api_ids" {
  value = try(module.resource[0].api_ids, null)
}

output "api_operation_ids" {
  value = try(module.resource[0].api_operation_ids, null)
}

output "api_operations" {
  value = try(module.resource[0].api_operations, null)
}

output "api_version_set_ids" {
  value = try(module.resource[0].api_version_set_ids, null)
}

output "api_version_sets" {
  value = try(module.resource[0].api_version_sets, null)
}

output "apim_gateway_url" {
  value = try(module.resource[0].apim_gateway_url, null)
}

output "apim_management_url" {
  value = try(module.resource[0].apim_management_url, null)
}

output "apis" {
  value = try(module.resource[0].apis, null)
}

output "backend_ids" {
  value = try(module.resource[0].backend_ids, null)
}

output "backends" {
  value = try(module.resource[0].backends, null)
}

output "certificates" {
  value = try(module.resource[0].certificates, null)
}

output "developer_portal_url" {
  value = try(module.resource[0].developer_portal_url, null)
}

output "gateway_regional_url" {
  value = try(module.resource[0].gateway_regional_url, null)
}

output "hostname_configuration" {
  value = try(module.resource[0].hostname_configuration, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "named_value_ids" {
  value = try(module.resource[0].named_value_ids, null)
}

output "named_values" {
  value = try(module.resource[0].named_values, null)
}

output "policy" {
  value = try(module.resource[0].policy, null)
}

output "portal_url" {
  value = try(module.resource[0].portal_url, null)
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "private_ip_addresses" {
  value = try(module.resource[0].private_ip_addresses, null)
}

output "product_ids" {
  value = try(module.resource[0].product_ids, null)
}

output "products" {
  value = try(module.resource[0].products, null)
}

output "public_ip_addresses" {
  value = try(module.resource[0].public_ip_addresses, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "scm_url" {
  value = try(module.resource[0].scm_url, null)
}

output "subscription_ids" {
  value     = try(module.resource[0].subscription_ids, null)
  sensitive = true
}

output "subscription_keys" {
  value     = try(module.resource[0].subscription_keys, null)
  sensitive = true
}

output "subscriptions" {
  value     = try(module.resource[0].subscriptions, null)
  sensitive = true
}

output "tenant_access" {
  value     = try(module.resource[0].tenant_access, null)
  sensitive = true
}

output "workspace_identity" {
  value = try(module.resource[0].workspace_identity, null)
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
