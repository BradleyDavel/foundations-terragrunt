output "id" {
  value = try(module.resource[0].id, null)
}

output "certificate_resource_ids" {
  value = try(module.resource[0].certificate_resource_ids, null)
}

output "custom_domain_verification_id" {
  value     = try(module.resource[0].custom_domain_verification_id, null)
  sensitive = true
}

output "dapr_ai_instrumentation_key" {
  value     = try(module.resource[0].dapr_ai_instrumentation_key, null)
  sensitive = true
}

output "dapr_component_resource_ids" {
  value = try(module.resource[0].dapr_component_resource_ids, null)
}

output "default_domain" {
  value = try(module.resource[0].default_domain, null)
}

output "docker_bridge_cidr" {
  value = try(module.resource[0].docker_bridge_cidr, null)
}

output "event_stream_endpoint" {
  value = try(module.resource[0].event_stream_endpoint, null)
}

output "infrastructure_resource_group" {
  value = try(module.resource[0].infrastructure_resource_group, null)
}

output "managed_certificate_resource_ids" {
  value = try(module.resource[0].managed_certificate_resource_ids, null)
}

output "managed_identities" {
  value = try(module.resource[0].managed_identities, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "platform_reserved_cidr" {
  value = try(module.resource[0].platform_reserved_cidr, null)
}

output "platform_reserved_dns_ip_address" {
  value = try(module.resource[0].platform_reserved_dns_ip_address, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "static_ip_address" {
  value = try(module.resource[0].static_ip_address, null)
}

output "storage_resource_ids" {
  value = try(module.resource[0].storage_resource_ids, null)
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}

output "label_context" {
  value = module.label.context
}

