output "events" {
  value       = one(module.resource[*].events)
  description = "The events."
}
output "topics" {
  value       = one(module.resource[*].topics)
  description = "The topics."
}
output "subscriptions" {
  value       = one(module.resource[*].subscriptions)
  description = "The subscriptions."
}
output "streams" {
  value       = one(module.resource[*].streams)
  description = "The streams."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
