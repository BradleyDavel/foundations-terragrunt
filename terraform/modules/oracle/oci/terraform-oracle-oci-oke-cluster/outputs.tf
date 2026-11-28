output "cluster_id" {
  value = one(module.resource[*].cluster_id)
}
output "endpoints" {
  value = one(module.resource[*].endpoints)
}
output "oidc_discovery_endpoint" {
  value = one(module.resource[*].oidc_discovery_endpoint)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
