output "autonomous_databases" {
  value       = one(module.resource[*].autonomous_databases)
  description = "The Autonomous Databases"
}
output "autonomous_databases_resources" {
  value       = one(module.resource[*].autonomous_databases_resources)
  description = "Minimal Autonomous Databases resources map for downstream dependency consumption."
}
output "autonomous_database_resources" {
  value       = one(module.resource[*].autonomous_database_resources)
  description = "Alias for autonomous_databases_resources for integrations that read the singular Autonomous Database output name."
}
output "autonomous_databases_dependency" {
  value       = one(module.resource[*].autonomous_databases_dependency)
  description = "Alias for Orchestrator Autonomous Databases dependency consumption."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
