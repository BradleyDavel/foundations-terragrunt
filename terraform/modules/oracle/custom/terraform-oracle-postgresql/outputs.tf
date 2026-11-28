output "admin_username" {
  value = one(oci_psql_db_system.this[*].admin_username)
}
output "apply_change_mode_to_stand_alone" {
  value = one(oci_psql_db_system.this[*].apply_change_mode_to_stand_alone)
}
output "config_id" {
  value = one(oci_psql_db_system.this[*].config_id)
}
output "defined_tags" {
  value = one(oci_psql_db_system.this[*].defined_tags)
}
output "description" {
  value = one(oci_psql_db_system.this[*].description)
}
output "freeform_tags" {
  value = one(oci_psql_db_system.this[*].freeform_tags)
}
output "id" {
  value = one(oci_psql_db_system.this[*].id)
}
output "instance_count" {
  value = one(oci_psql_db_system.this[*].instance_count)
}
output "instance_memory_size_in_gbs" {
  value = one(oci_psql_db_system.this[*].instance_memory_size_in_gbs)
}
output "instance_ocpu_count" {
  value = one(oci_psql_db_system.this[*].instance_ocpu_count)
}
output "instances" {
  value = one(oci_psql_db_system.this[*].instances)
}
output "lifecycle_details" {
  value = one(oci_psql_db_system.this[*].lifecycle_details)
}
output "state" {
  value = one(oci_psql_db_system.this[*].state)
}
output "system_role" {
  value = one(oci_psql_db_system.this[*].system_role)
}
output "system_tags" {
  value = one(oci_psql_db_system.this[*].system_tags)
}
output "system_type" {
  value = one(oci_psql_db_system.this[*].system_type)
}
output "time_created" {
  value = one(oci_psql_db_system.this[*].time_created)
}
output "time_updated" {
  value = one(oci_psql_db_system.this[*].time_updated)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "display_name" {
  value = one(oci_psql_db_system.this[*].display_name)
}
