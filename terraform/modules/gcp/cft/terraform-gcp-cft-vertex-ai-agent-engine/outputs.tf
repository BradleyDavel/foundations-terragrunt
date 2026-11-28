output "reasoning_engine_id" {
  value       = one(module.resource[*].reasoning_engine_id)
  description = "The unique identifier for the Reasoning Engine resource."
}

output "reasoning_engine_name" {
  value       = one(module.resource[*].reasoning_engine_name)
  description = "The generated name of the Reasoning Engine."
}

output "reasoning_engine" {
  value       = one(module.resource[*].reasoning_engine)
  description = "The full google_vertex_ai_reasoning_engine resource object."
}

output "effective_identity" {
  value       = one(module.resource[*].effective_identity)
  description = "The service identity used for the Reasoning Engine deployment."
}

output "reasoning_engine_console_url" {
  value       = one(module.resource[*].reasoning_engine_console_url)
  description = "The URL to the Vertex AI Agent Engine console page."
}

output "reasoning_engine_url" {
  value       = one(module.resource[*].reasoning_engine_url)
  description = "The full regional API URL for the Reasoning Engine interaction."
}

output "discovery_filter" {
  value       = one(module.resource[*].discovery_filter)
  description = "The pre-formatted filter string to discover this agent in the registry."
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  description = "GCP metadata labels; these are distinct from Compute Engine network tags."
  value       = module.label.labels
}
