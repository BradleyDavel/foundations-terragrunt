output "compartment_id" {
  value       = one(module.resource[*].compartment_id)
  description = "Compartment ocid"
  // This allows the compartment ID to be retrieved from the resource if it exists, and if not to use the data source.
}
output "parent_compartment_id" {
  value       = one(module.resource[*].parent_compartment_id)
  description = "Parent Compartment ocid"
  // This allows the compartment ID to be retrieved from the resource if it exists, and if not to use the data source.
}
output "compartment_name" {
  value       = one(module.resource[*].compartment_name)
  description = "Compartment name"
}
output "compartment_description" {
  value       = one(module.resource[*].compartment_description)
  description = "Compartment description"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
