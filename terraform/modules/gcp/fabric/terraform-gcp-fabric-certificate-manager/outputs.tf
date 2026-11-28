output "certificate_ids" {
  value       = one(module.resource[*].certificate_ids)
  description = "Certificate ids."
}

output "certificates" {
  value       = one(module.resource[*].certificates)
  description = "Certificates."
}

output "dns_authorizations" {
  value       = one(module.resource[*].dns_authorizations)
  description = "DNS authorizations."
}

output "map" {
  value       = one(module.resource[*].map)
  description = "Map."
}

output "map_id" {
  value       = one(module.resource[*].map_id)
  description = "Map id."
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
