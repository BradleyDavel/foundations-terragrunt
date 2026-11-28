output "k8s_service_account_name" {
  value       = one(module.resource[*].k8s_service_account_name)
  description = "Name of k8s service account."
}

output "k8s_service_account_namespace" {
  value       = one(module.resource[*].k8s_service_account_namespace)
  description = "Namespace of k8s service account."
}

output "gcp_service_account_email" {
  value       = one(module.resource[*].gcp_service_account_email)
  description = "Email address of GCP service account."
}

output "gcp_service_account_fqn" {
  value       = one(module.resource[*].gcp_service_account_fqn)
  description = "FQN of GCP service account."
}

output "gcp_service_account_name" {
  value       = one(module.resource[*].gcp_service_account_name)
  description = "Name of GCP service account."
}

output "gcp_service_account" {
  value       = one(module.resource[*].gcp_service_account)
  description = "GCP service account."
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
