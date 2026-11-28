output "bastions" {
  value       = one(module.resource[*].bastions)
  description = "The bastions service details."
}
output "sessions" {
  value       = one(module.resource[*].sessions)
  description = "The bastion sessions connection string."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
