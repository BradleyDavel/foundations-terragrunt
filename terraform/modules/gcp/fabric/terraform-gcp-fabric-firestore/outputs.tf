output "firestore_database" {
  value       = one(module.resource[*].firestore_database)
  description = "Firestore database."
}

output "firestore_document_ids" {
  value       = one(module.resource[*].firestore_document_ids)
  description = "Firestore document ids."
}

output "firestore_documents" {
  value       = one(module.resource[*].firestore_documents)
  description = "Firestore documents."
}

output "firestore_field_ids" {
  value       = one(module.resource[*].firestore_field_ids)
  description = "Firestore field ids."
}

output "firestore_fields" {
  value       = one(module.resource[*].firestore_fields)
  description = "Firestore fields."
}

output "firestore_index_ids" {
  value       = one(module.resource[*].firestore_index_ids)
  description = "Firestore index ids."
}

output "firestore_indexes" {
  value       = one(module.resource[*].firestore_indexes)
  description = "Firestore indexes."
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
