output "topics" {
  value       = one(module.resource[*].topics)
  description = "The topics."
}
output "subscriptions" {
  value       = one(module.resource[*].subscriptions)
  description = "The subscriptions."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
