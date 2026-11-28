output "id" {
  value       = one(module.resource[*].id)
  description = "The memorystore instance ID."
}

output "host" {
  value       = one(module.resource[*].host)
  description = "The IP address of the instance."
}

output "port" {
  value       = one(module.resource[*].port)
  description = "The port number of the exposed Redis endpoint."
}

output "read_endpoint" {
  value       = one(module.resource[*].read_endpoint)
  description = " The IP address of the exposed readonly Redis endpoint."
}

output "region" {
  value       = one(module.resource[*].region)
  description = "The region the instance lives in."
}

output "current_location_id" {
  value       = one(module.resource[*].current_location_id)
  description = "The current zone where the Redis endpoint is placed."
}

output "persistence_iam_identity" {
  value       = one(module.resource[*].persistence_iam_identity)
  description = "Cloud IAM identity used by import/export operations. Format is 'serviceAccount:'. May change over time"
}

output "auth_string" {
  value       = one(module.resource[*].auth_string)
  description = "AUTH String set on the instance. This field will only be populated if auth_enabled is true."
  sensitive   = true
}

output "server_ca_certs" {
  value       = one(module.resource[*].server_ca_certs)
  description = "List of server CA certificates for the instance"
  sensitive   = false
}

output "env_vars" {
  value       = one(module.resource[*].env_vars)
  description = "Exported environment variables"
}

output "apphub_service_uri" {
  value       = one(module.resource[*].apphub_service_uri)
  description = "Service URI in CAIS style to be used by Apphub."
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
