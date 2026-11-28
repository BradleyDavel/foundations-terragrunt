output "streams" {
  value       = one(module.resource[*].streams)
  description = "The streams."
}
output "stream_pools" {
  value       = one(module.resource[*].stream_pools)
  description = "The (custom) stream pools."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
