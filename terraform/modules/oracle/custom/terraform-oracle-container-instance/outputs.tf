output "availability_domain" {
  value = one(oci_container_instances_container_instance.this[*].availability_domain)
}
output "compartment_id" {
  value = one(oci_container_instances_container_instance.this[*].compartment_id)
}
output "container_count" {
  value = one(oci_container_instances_container_instance.this[*].container_count)
}
output "container_restart_policy" {
  value = one(oci_container_instances_container_instance.this[*].container_restart_policy)
}
output "defined_tags" {
  value = one(oci_container_instances_container_instance.this[*].defined_tags)
}
output "display_name" {
  value = one(oci_container_instances_container_instance.this[*].display_name)
}
output "fault_domain" {
  value = one(oci_container_instances_container_instance.this[*].fault_domain)
}
output "freeform_tags" {
  value = one(oci_container_instances_container_instance.this[*].freeform_tags)
}
output "graceful_shutdown_timeout_in_seconds" {
  value = one(oci_container_instances_container_instance.this[*].graceful_shutdown_timeout_in_seconds)
}
output "id" {
  value = one(oci_container_instances_container_instance.this[*].id)
}
output "lifecycle_details" {
  value = one(oci_container_instances_container_instance.this[*].lifecycle_details)
}
output "shape" {
  value = one(oci_container_instances_container_instance.this[*].shape)
}
output "state" {
  value = one(oci_container_instances_container_instance.this[*].state)
}
output "system_tags" {
  value = one(oci_container_instances_container_instance.this[*].system_tags)
}
output "tenant_id" {
  value = one(oci_container_instances_container_instance.this[*].tenant_id)
}
output "time_created" {
  value = one(oci_container_instances_container_instance.this[*].time_created)
}
output "time_updated" {
  value = one(oci_container_instances_container_instance.this[*].time_updated)
}
output "volume_count" {
  value = one(oci_container_instances_container_instance.this[*].volume_count)
}
output "vnics" {
  value = one(oci_container_instances_container_instance.this[*].vnics)
}
output "containers" {
  value     = one(oci_container_instances_container_instance.this[*].containers)
  sensitive = true
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
