output "id" {
  value       = one(module.resource[*].id)
  description = "The Vertex AI Workbench instance ID."
}

output "proxy_uri" {
  value       = one(module.resource[*].proxy_uri)
  description = "The proxy endpoint that is used to access the Jupyter notebook."
}

output "creator" {
  value       = one(module.resource[*].creator)
  description = "Email address of entity that sent original CreateInstance request."
}

output "state" {
  value       = one(module.resource[*].state)
  description = "The state of the Vertex AI Workbench instance."
}

output "upgrade_history" {
  value       = one(module.resource[*].upgrade_history)
  description = "The upgrade history of the Vertex AI Workbench instance."
}

output "health_state" {
  value       = one(module.resource[*].health_state)
  description = "The health state of the Vertex AI Workbench instance."
}

output "health_info" {
  value       = one(module.resource[*].health_info)
  description = "Additional information about the the Vertex AI Workbench instance's health."
}

output "work_bench" {
  value       = one(module.resource[*].work_bench)
  description = "Workbenchs created"
}

output "workbench_name" {
  value       = one(module.resource[*].workbench_name)
  description = "The name of the Vertex AI Workbench instance"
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
