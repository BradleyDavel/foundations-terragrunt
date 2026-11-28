output "drg_id" {
  value       = one(module.resource[*].drg_id)
  description = "id of drg if it is created"
}
output "drg_display_name" {
  value       = one(module.resource[*].drg_display_name)
  description = "display name of drg if it is created"
}
output "drg_all_attributes" {
  value       = one(module.resource[*].drg_all_attributes)
  description = "all attributes of created drg"
}
output "drg_attachment_all_attributes" {
  value       = one(module.resource[*].drg_attachment_all_attributes)
  description = "all attributes related to drg attachment"
}
output "drg_summary" {
  value       = one(module.resource[*].drg_summary)
  description = "drg information summary"
}
output "rpc_ids" {
  value       = one(module.resource[*].rpc_ids)
  description = "IDs of created RPCs"
}
output "rpc_all_attributes" {
  value       = one(module.resource[*].rpc_all_attributes)
  description = "all attributes of created RPCs"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
