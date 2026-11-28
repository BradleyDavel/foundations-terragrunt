output "type" {
  value       = one(module.resource[*].type)
  description = "The DNS zone type."
}

output "name" {
  value       = one(module.resource[*].name)
  description = "The DNS zone name."
}

output "domain" {
  value       = one(module.resource[*].domain)
  description = "The DNS zone domain."
}

output "name_servers" {
  value       = one(module.resource[*].name_servers)
  description = "The DNS zone name servers."
}

output "etag" {
  value       = one(module.resource[*].etag)
  description = "The etag of the IAM policy"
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
