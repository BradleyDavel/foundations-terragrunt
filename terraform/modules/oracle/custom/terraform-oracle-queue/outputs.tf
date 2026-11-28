output "channel_consumption_limit" {
  value = one(oci_queue_queue.this[*].channel_consumption_limit)
}
output "custom_encryption_key_id" {
  value = one(oci_queue_queue.this[*].custom_encryption_key_id)
}
output "dead_letter_queue_delivery_count" {
  value = one(oci_queue_queue.this[*].dead_letter_queue_delivery_count)
}
output "defined_tags" {
  value = one(oci_queue_queue.this[*].defined_tags)
}
output "freeform_tags" {
  value = one(oci_queue_queue.this[*].freeform_tags)
}
output "id" {
  value = one(oci_queue_queue.this[*].id)
}
output "lifecycle_details" {
  value = one(oci_queue_queue.this[*].lifecycle_details)
}
output "messages_endpoint" {
  value = one(oci_queue_queue.this[*].messages_endpoint)
}
output "retention_in_seconds" {
  value = one(oci_queue_queue.this[*].retention_in_seconds)
}
output "state" {
  value = one(oci_queue_queue.this[*].state)
}
output "system_tags" {
  value = one(oci_queue_queue.this[*].system_tags)
}
output "time_created" {
  value = one(oci_queue_queue.this[*].time_created)
}
output "time_updated" {
  value = one(oci_queue_queue.this[*].time_updated)
}
output "timeout_in_seconds" {
  value = one(oci_queue_queue.this[*].timeout_in_seconds)
}
output "visibility_in_seconds" {
  value = one(oci_queue_queue.this[*].visibility_in_seconds)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "display_name" {
  value = one(oci_queue_queue.this[*].display_name)
}
