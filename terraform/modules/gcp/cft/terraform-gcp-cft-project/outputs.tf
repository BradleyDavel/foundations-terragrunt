output "project_name" {
  value       = one(module.resource[*].project_name)
  description = "Name of the project"
}

output "project_id" {
  value       = one(module.resource[*].project_id)
  description = "ID of the project"
}

output "project_number" {
  value       = one(module.resource[*].project_number)
  description = "Numeric identifier for the project"
}

output "domain" {
  value       = one(module.resource[*].domain)
  description = "The organization's domain"
}

output "group_email" {
  value       = one(module.resource[*].group_email)
  description = "The email of the G Suite group with group_name"
}

output "service_account_id" {
  value       = one(module.resource[*].service_account_id)
  description = "The id of the default service account"
}

output "service_account_display_name" {
  value       = one(module.resource[*].service_account_display_name)
  description = "The display name of the default service account"
}

output "service_account_email" {
  value       = one(module.resource[*].service_account_email)
  description = "The email of the default service account"
}

output "service_account_name" {
  value       = one(module.resource[*].service_account_name)
  description = "The fully-qualified name of the default service account"
}

output "service_account_unique_id" {
  value       = one(module.resource[*].service_account_unique_id)
  description = "The unique id of the default service account"
}

output "project_bucket_self_link" {
  value       = one(module.resource[*].project_bucket_self_link)
  description = "Project's bucket selfLink"
}

output "project_bucket_url" {
  value       = one(module.resource[*].project_bucket_url)
  description = "Project's bucket url"
}

output "api_s_account" {
  value       = one(module.resource[*].api_s_account)
  description = "API service account email"
}

output "api_s_account_fmt" {
  value       = one(module.resource[*].api_s_account_fmt)
  description = "API service account email formatted for terraform use"
}

output "enabled_apis" {
  value       = one(module.resource[*].enabled_apis)
  description = "Enabled APIs in the project"
}

output "enabled_api_identities" {
  value       = one(module.resource[*].enabled_api_identities)
  description = "Enabled API identities in the project"
}

output "budget_name" {
  value       = one(module.resource[*].budget_name)
  description = "The name of the budget if created"
}

output "tag_bindings" {
  value       = one(module.resource[*].tag_bindings)
  description = "Tag bindings"
}

output "usage_report_export_bucket" {
  value       = one(module.resource[*].usage_report_export_bucket)
  description = "GCE usage reports bucket"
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
