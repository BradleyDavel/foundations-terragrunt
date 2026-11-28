output "active_slot" {
  value = try(module.resource[0].active_slot, null)
}

output "custom_domain_verification_id" {
  value     = try(module.resource[0].custom_domain_verification_id, null)
  sensitive = true
}

output "deployment_slots" {
  value = try(module.resource[0].deployment_slots, null)
}

output "identity_principal_id" {
  value = try(module.resource[0].identity_principal_id, null)
}

output "kind" {
  value = try(module.resource[0].kind, null)
}

output "location" {
  value = try(module.resource[0].location, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "os_type" {
  value = try(module.resource[0].os_type, null)
}

output "private_endpoints" {
  value = try(module.resource[0].private_endpoints, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
  # tflint-ignore: avm_output_entire_resource_disallowed
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_uri" {
  value = try(module.resource[0].resource_uri, null)
}

output "system_assigned_mi_principal_id" {
  value = try(module.resource[0].system_assigned_mi_principal_id, null)
}

output "system_assigned_mi_principal_id_slots" {
  value = try(module.resource[0].system_assigned_mi_principal_id_slots, null)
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
