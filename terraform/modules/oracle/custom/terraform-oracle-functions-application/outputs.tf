output "config" {
  value = one(oci_functions_application.this[*].config)
}
output "defined_tags" {
  value = one(oci_functions_application.this[*].defined_tags)
}
output "freeform_tags" {
  value = one(oci_functions_application.this[*].freeform_tags)
}
output "id" {
  value = one(oci_functions_application.this[*].id)
}
output "network_security_group_ids" {
  value = one(oci_functions_application.this[*].network_security_group_ids)
}
output "security_attributes" {
  value = one(oci_functions_application.this[*].security_attributes)
}
output "shape" {
  value = one(oci_functions_application.this[*].shape)
}
output "state" {
  value = one(oci_functions_application.this[*].state)
}
output "syslog_url" {
  value = one(oci_functions_application.this[*].syslog_url)
}
output "time_created" {
  value = one(oci_functions_application.this[*].time_created)
}
output "time_updated" {
  value = one(oci_functions_application.this[*].time_updated)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "display_name" {
  value = one(oci_functions_application.this[*].display_name)
}
