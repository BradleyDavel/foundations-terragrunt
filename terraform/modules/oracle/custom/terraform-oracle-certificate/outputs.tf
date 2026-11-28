output "certificate_profile_type" {
  value = one(oci_certificates_management_certificate.this[*].certificate_profile_type)
}
output "certificate_revocation_list_details" {
  value = one(oci_certificates_management_certificate.this[*].certificate_revocation_list_details)
}
output "config_type" {
  value = one(oci_certificates_management_certificate.this[*].config_type)
}
output "current_version" {
  value = one(oci_certificates_management_certificate.this[*].current_version)
}
output "current_version_number" {
  value = one(oci_certificates_management_certificate.this[*].current_version_number)
}
output "defined_tags" {
  value = one(oci_certificates_management_certificate.this[*].defined_tags)
}
output "freeform_tags" {
  value = one(oci_certificates_management_certificate.this[*].freeform_tags)
}
output "id" {
  value = one(oci_certificates_management_certificate.this[*].id)
}
output "issuer_certificate_authority_id" {
  value = one(oci_certificates_management_certificate.this[*].issuer_certificate_authority_id)
}
output "key_algorithm" {
  value = one(oci_certificates_management_certificate.this[*].key_algorithm)
}
output "lifecycle_details" {
  value = one(oci_certificates_management_certificate.this[*].lifecycle_details)
}
output "signature_algorithm" {
  value = one(oci_certificates_management_certificate.this[*].signature_algorithm)
}
output "state" {
  value = one(oci_certificates_management_certificate.this[*].state)
}
output "subject" {
  value = one(oci_certificates_management_certificate.this[*].subject)
}
output "time_created" {
  value = one(oci_certificates_management_certificate.this[*].time_created)
}
output "time_of_deletion" {
  value = one(oci_certificates_management_certificate.this[*].time_of_deletion)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "name" {
  value = one(oci_certificates_management_certificate.this[*].name)
}
