output "log_groups" {
  value       = one(module.resource[*].log_groups)
  description = "The log groups."
}
output "service_logs" {
  value       = one(module.resource[*].service_logs)
  description = "The logs."
}
output "custom_logs" {
  value       = one(module.resource[*].custom_logs)
  description = "The custom logs."
}
output "custom_logs_agent_config" {
  value       = one(module.resource[*].custom_logs_agent_config)
  description = "The agent configurations for custom logs."
}
output "logging_analytics_log_groups" {
  value       = one(module.resource[*].logging_analytics_log_groups)
  description = "Logging analytics log groups"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
