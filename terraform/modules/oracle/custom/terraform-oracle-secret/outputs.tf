output "current_version_number" {
  value = one(oci_vault_secret.this[*].current_version_number)
}
output "defined_tags" {
  value = one(oci_vault_secret.this[*].defined_tags)
}
output "description" {
  value = one(oci_vault_secret.this[*].description)
}
output "freeform_tags" {
  value = one(oci_vault_secret.this[*].freeform_tags)
}
output "id" {
  value = one(oci_vault_secret.this[*].id)
}
output "is_auto_generation_enabled" {
  value = one(oci_vault_secret.this[*].is_auto_generation_enabled)
}
output "is_replica" {
  value = one(oci_vault_secret.this[*].is_replica)
}
output "last_rotation_time" {
  value = one(oci_vault_secret.this[*].last_rotation_time)
}
output "lifecycle_details" {
  value = one(oci_vault_secret.this[*].lifecycle_details)
}
output "metadata" {
  value = one(oci_vault_secret.this[*].metadata)
}
output "next_rotation_time" {
  value = one(oci_vault_secret.this[*].next_rotation_time)
}
output "rotation_status" {
  value = one(oci_vault_secret.this[*].rotation_status)
}
output "source_region_information" {
  value = one(oci_vault_secret.this[*].source_region_information)
}
output "state" {
  value = one(oci_vault_secret.this[*].state)
}
output "time_created" {
  value = one(oci_vault_secret.this[*].time_created)
}
output "time_of_current_version_expiry" {
  value = one(oci_vault_secret.this[*].time_of_current_version_expiry)
}
output "time_of_deletion" {
  value = one(oci_vault_secret.this[*].time_of_deletion)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "secret_name" {
  value = one(oci_vault_secret.this[*].secret_name)
}
