output "backup_id" {
  value = one(oci_redis_redis_cluster.this[*].backup_id)
}
output "cluster_mode" {
  value = one(oci_redis_redis_cluster.this[*].cluster_mode)
}
output "cluster_replication_topology" {
  value = one(oci_redis_redis_cluster.this[*].cluster_replication_topology)
}
output "cluster_role" {
  value = one(oci_redis_redis_cluster.this[*].cluster_role)
}
output "defined_tags" {
  value = one(oci_redis_redis_cluster.this[*].defined_tags)
}
output "discovery_endpoint_ip_address" {
  value = one(oci_redis_redis_cluster.this[*].discovery_endpoint_ip_address)
}
output "discovery_fqdn" {
  value = one(oci_redis_redis_cluster.this[*].discovery_fqdn)
}
output "freeform_tags" {
  value = one(oci_redis_redis_cluster.this[*].freeform_tags)
}
output "id" {
  value = one(oci_redis_redis_cluster.this[*].id)
}
output "lifecycle_details" {
  value = one(oci_redis_redis_cluster.this[*].lifecycle_details)
}
output "node_collection" {
  value = one(oci_redis_redis_cluster.this[*].node_collection)
}
output "nsg_ids" {
  value = one(oci_redis_redis_cluster.this[*].nsg_ids)
}
output "oci_cache_config_set_id" {
  value = one(oci_redis_redis_cluster.this[*].oci_cache_config_set_id)
}
output "primary_endpoint_ip_address" {
  value = one(oci_redis_redis_cluster.this[*].primary_endpoint_ip_address)
}
output "primary_fqdn" {
  value = one(oci_redis_redis_cluster.this[*].primary_fqdn)
}
output "replicas_endpoint_ip_address" {
  value = one(oci_redis_redis_cluster.this[*].replicas_endpoint_ip_address)
}
output "replicas_fqdn" {
  value = one(oci_redis_redis_cluster.this[*].replicas_fqdn)
}
output "security_attributes" {
  value = one(oci_redis_redis_cluster.this[*].security_attributes)
}
output "shard_count" {
  value = one(oci_redis_redis_cluster.this[*].shard_count)
}
output "state" {
  value = one(oci_redis_redis_cluster.this[*].state)
}
output "system_tags" {
  value = one(oci_redis_redis_cluster.this[*].system_tags)
}
output "time_created" {
  value = one(oci_redis_redis_cluster.this[*].time_created)
}
output "time_updated" {
  value = one(oci_redis_redis_cluster.this[*].time_updated)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "display_name" {
  value = one(oci_redis_redis_cluster.this[*].display_name)
}
