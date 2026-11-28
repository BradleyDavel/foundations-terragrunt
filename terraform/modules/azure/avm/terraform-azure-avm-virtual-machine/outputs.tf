output "admin_generated_ssh_private_key" {
  value     = try(module.resource[0].admin_generated_ssh_private_key, null)
  sensitive = true
}

output "admin_password" {
  value     = try(module.resource[0].admin_password, null)
  sensitive = true
}

output "admin_ssh_keys" {
  value     = try(module.resource[0].admin_ssh_keys, null)
  sensitive = true
}

output "admin_username" {
  value = try(module.resource[0].admin_username, null)
}

output "data_disks" {
  value = try(module.resource[0].data_disks, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "network_interfaces" {
  value = try(module.resource[0].network_interfaces, null)
}

output "public_ips" {
  value = try(module.resource[0].public_ips, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "system_assigned_mi_principal_id" {
  value = try(module.resource[0].system_assigned_mi_principal_id, null)
}

output "virtual_machine" {
  value     = try(module.resource[0].virtual_machine, null)
  sensitive = true
}

output "virtual_machine_azurerm" {
  value = try(module.resource[0].virtual_machine_azurerm, null)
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
