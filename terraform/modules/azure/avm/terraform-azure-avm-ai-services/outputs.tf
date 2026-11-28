output "endpoint" {
  value = try(module.resource[0].endpoint, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "primary_access_key" {
  value     = try(module.resource[0].primary_access_key, null)
  sensitive = true
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "rai_policy_id" {
  value = try(module.resource[0].rai_policy_id, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_cognitive_deployment" {
  value = try(module.resource[0].resource_cognitive_deployment, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_sensitive" {
  value     = try(module.resource[0].resource_sensitive, null)
  sensitive = true
}

output "secondary_access_key" {
  value     = try(module.resource[0].secondary_access_key, null)
  sensitive = true
}

output "system_assigned_mi_principal_id" {
  value = try(module.resource[0].system_assigned_mi_principal_id, null)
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
