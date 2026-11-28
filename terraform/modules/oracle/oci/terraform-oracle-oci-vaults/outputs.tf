output "vaults" {
  value       = one(module.resource[*].vaults)
  description = "The vaults."
}
output "keys" {
  value       = one(module.resource[*].keys)
  description = "The keys."
}
output "keys_versions" {
  value       = one(module.resource[*].keys_versions)
  description = "The keys versions."
}
output "policies" {
  value       = one(module.resource[*].policies)
  description = "The policies."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
