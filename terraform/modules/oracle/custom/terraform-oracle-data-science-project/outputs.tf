output "created_by" {
  value = one(oci_datascience_project.this[*].created_by)
}
output "defined_tags" {
  value = one(oci_datascience_project.this[*].defined_tags)
}
output "description" {
  value = one(oci_datascience_project.this[*].description)
}
output "display_name" {
  value = one(oci_datascience_project.this[*].display_name)
}
output "freeform_tags" {
  value = one(oci_datascience_project.this[*].freeform_tags)
}
output "id" {
  value = one(oci_datascience_project.this[*].id)
}
output "state" {
  value = one(oci_datascience_project.this[*].state)
}
output "system_tags" {
  value = one(oci_datascience_project.this[*].system_tags)
}
output "time_created" {
  value = one(oci_datascience_project.this[*].time_created)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
