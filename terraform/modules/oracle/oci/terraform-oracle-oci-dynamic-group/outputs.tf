output "dynamic_group_id" {
  value       = one(module.resource[*].dynamic_group_id)
  description = "Dynamic Group ocid"
}
output "dynamic_group_name" {
  value       = one(module.resource[*].dynamic_group_name)
  description = "Dynamic Group name"
}
output "name_ocid" {
  value       = one(module.resource[*].name_ocid)
  description = "Dynamic Group name and associated OCID"
}
output "dynamic_group_policy_name" {
  value       = one(module.resource[*].dynamic_group_policy_name)
  description = "Dynamic Group policy name"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
