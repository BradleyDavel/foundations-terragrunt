output "api" {
  value       = one(module.resource[*].api)
  description = "API."
}

output "api_config" {
  value       = one(module.resource[*].api_config)
  description = "API configs."
}

output "api_config_id" {
  value       = one(module.resource[*].api_config_id)
  description = "The identifiers of the API configs."
}

output "api_id" {
  value       = one(module.resource[*].api_id)
  description = "API identifier."
}

output "default_hostname" {
  value       = one(module.resource[*].default_hostname)
  description = "The default host names of the API gateway."
}

output "gateway" {
  value       = one(module.resource[*].gateway)
  description = "API gateways."
}

output "gateway_id" {
  value       = one(module.resource[*].gateway_id)
  description = "The identifiers of the API gateways."
}

output "service_account" {
  value       = one(module.resource[*].service_account)
  description = "Service account resource."
}

output "service_account_email" {
  value       = one(module.resource[*].service_account_email)
  description = "The service account for creating API configs."
}

output "service_account_iam_email" {
  value       = one(module.resource[*].service_account_iam_email)
  description = "The service account for creating API configs."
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
