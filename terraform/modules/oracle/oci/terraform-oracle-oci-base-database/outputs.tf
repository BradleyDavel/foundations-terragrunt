output "db_systems" {
  value       = one(module.resource[*].db_systems)
  description = "The deployed Base Database Service DB Systems."
}
output "additional_pdbs" {
  value       = one(module.resource[*].additional_pdbs)
  description = "The additional Pluggable Databases managed by this module."
}
output "db_system_resources" {
  value       = one(module.resource[*].db_system_resources)
  description = "Minimal DB System resource map for downstream dependency consumption."
}
output "db_system_dependency" {
  value       = one(module.resource[*].db_system_dependency)
  description = "Alias of db_system_resources for direct common-database consumption."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
