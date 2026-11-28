output "service_connectors" {
  value       = one(module.resource[*].service_connectors)
  description = "The service connectors."
}
output "service_connector_policies" {
  value       = one(module.resource[*].service_connector_policies)
  description = "The service connector policies."
}
output "service_connector_buckets" {
  value       = one(module.resource[*].service_connector_buckets)
  description = "The service connector buckets."
}
output "service_connector_streams" {
  value       = one(module.resource[*].service_connector_streams)
  description = "The service connector streams."
}
output "service_connector_topics" {
  value       = one(module.resource[*].service_connector_topics)
  description = "The service connector topics."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
