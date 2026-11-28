output "certificate_id" {
  value = one(oci_apigateway_gateway.this[*].certificate_id)
}
output "defined_tags" {
  value = one(oci_apigateway_gateway.this[*].defined_tags)
}
output "display_name" {
  value = one(oci_apigateway_gateway.this[*].display_name)
}
output "freeform_tags" {
  value = one(oci_apigateway_gateway.this[*].freeform_tags)
}
output "hostname" {
  value = one(oci_apigateway_gateway.this[*].hostname)
}
output "id" {
  value = one(oci_apigateway_gateway.this[*].id)
}
output "ip_addresses" {
  value = one(oci_apigateway_gateway.this[*].ip_addresses)
}
output "ip_mode" {
  value = one(oci_apigateway_gateway.this[*].ip_mode)
}
output "is_lock_override" {
  value = one(oci_apigateway_gateway.this[*].is_lock_override)
}
output "lifecycle_details" {
  value = one(oci_apigateway_gateway.this[*].lifecycle_details)
}
output "network_security_group_ids" {
  value = one(oci_apigateway_gateway.this[*].network_security_group_ids)
}
output "state" {
  value = one(oci_apigateway_gateway.this[*].state)
}
output "system_tags" {
  value = one(oci_apigateway_gateway.this[*].system_tags)
}
output "time_created" {
  value = one(oci_apigateway_gateway.this[*].time_created)
}
output "time_updated" {
  value = one(oci_apigateway_gateway.this[*].time_updated)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
