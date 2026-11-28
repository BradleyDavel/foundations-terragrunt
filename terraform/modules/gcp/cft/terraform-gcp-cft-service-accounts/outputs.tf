output "service_account" {
  value       = one(module.resource[*].service_account)
  description = "Service account resource (for single use)."
}

output "email" {
  value       = one(module.resource[*].email)
  description = "Service account email (for single use)."
}

output "iam_email" {
  value       = one(module.resource[*].iam_email)
  description = "IAM-format service account email (for single use)."
}

output "key" {
  value       = one(module.resource[*].key)
  description = "Service account key (for single use)."
  sensitive   = true
}

output "service_accounts" {
  value       = one(module.resource[*].service_accounts)
  description = "Service account resources as list."
}

output "service_accounts_map" {
  value       = one(module.resource[*].service_accounts_map)
  description = "Service account resources by name."
}

output "emails" {
  value       = one(module.resource[*].emails)
  description = "Service account emails by name."
}

output "iam_emails" {
  value       = one(module.resource[*].iam_emails)
  description = "IAM-format service account emails by name."
}

output "emails_list" {
  value       = one(module.resource[*].emails_list)
  description = "Service account emails as list."
}

output "iam_emails_list" {
  value       = one(module.resource[*].iam_emails_list)
  description = "IAM-format service account emails as list."
}

output "keys" {
  value       = one(module.resource[*].keys)
  description = "Map of service account keys."
  sensitive   = true
}

output "disabled" {
  value       = one(module.resource[*].disabled)
  description = "The disabled status of the service accounts."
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
