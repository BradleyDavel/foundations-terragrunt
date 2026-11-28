output "defined_tags" {
  value = one(oci_dns_zone.this[*].defined_tags)
}
output "dnssec_config" {
  value = one(oci_dns_zone.this[*].dnssec_config)
}
output "dnssec_state" {
  value = one(oci_dns_zone.this[*].dnssec_state)
}
output "freeform_tags" {
  value = one(oci_dns_zone.this[*].freeform_tags)
}
output "id" {
  value = one(oci_dns_zone.this[*].id)
}
output "is_protected" {
  value = one(oci_dns_zone.this[*].is_protected)
}
output "nameservers" {
  value = one(oci_dns_zone.this[*].nameservers)
}
output "resolution_mode" {
  value = one(oci_dns_zone.this[*].resolution_mode)
}
output "scope" {
  value = one(oci_dns_zone.this[*].scope)
}
output "self" {
  value = one(oci_dns_zone.this[*].self)
}
output "serial" {
  value = one(oci_dns_zone.this[*].serial)
}
output "state" {
  value = one(oci_dns_zone.this[*].state)
}
output "time_created" {
  value = one(oci_dns_zone.this[*].time_created)
}
output "version" {
  value = one(oci_dns_zone.this[*].version)
}
output "zone_transfer_servers" {
  value = one(oci_dns_zone.this[*].zone_transfer_servers)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "name" {
  value = one(oci_dns_zone.this[*].name)
}
