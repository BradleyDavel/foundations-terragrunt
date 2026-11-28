output "bucket" {
  value       = one(module.resource[*].bucket)
  description = "The created storage bucket"
}

output "name" {
  value       = one(module.resource[*].name)
  description = "Bucket name."
}

output "url" {
  value       = one(module.resource[*].url)
  description = "Bucket URL."
}

output "internal_kms_configuration" {
  value       = one(module.resource[*].internal_kms_configuration)
  description = "The intenal KMS Resource."
}

output "apphub_service_uri" {
  value       = one(module.resource[*].apphub_service_uri)
  description = "URI in CAIS style to be used by Apphub."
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
