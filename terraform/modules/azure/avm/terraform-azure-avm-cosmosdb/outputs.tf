output "access_key_metadata_writes_enabled" {
  value = try(module.resource[0].access_key_metadata_writes_enabled, null)
}

output "analytical_storage" {
  value = try(module.resource[0].analytical_storage, null)
}

output "analytical_storage_enabled" {
  value = try(module.resource[0].analytical_storage_enabled, null)
}

output "automatic_failover_enabled" {
  value = try(module.resource[0].automatic_failover_enabled, null)
}

output "backup" {
  value = try(module.resource[0].backup, null)
}

output "capabilities" {
  value = try(module.resource[0].capabilities, null)
}

output "capacity" {
  value = try(module.resource[0].capacity, null)
}

output "consistency_policy" {
  value = try(module.resource[0].consistency_policy, null)
}

output "cors_rule" {
  value = try(module.resource[0].cors_rule, null)
}

output "cosmosdb_keys" {
  value     = try(module.resource[0].cosmosdb_keys, null)
  sensitive = true
}

output "cosmosdb_mongodb_connection_strings" {
  value     = try(module.resource[0].cosmosdb_mongodb_connection_strings, null)
  sensitive = true
}

output "cosmosdb_sql_connection_strings" {
  value     = try(module.resource[0].cosmosdb_sql_connection_strings, null)
  sensitive = true
}

output "default_identity_type" {
  value = try(module.resource[0].default_identity_type, null)
}

output "endpoint" {
  value = try(module.resource[0].endpoint, null)
}

output "free_tier_enabled" {
  value = try(module.resource[0].free_tier_enabled, null)
}

output "geo_location" {
  value = try(module.resource[0].geo_location, null)
}

output "identity" {
  value = try(module.resource[0].identity, null)
}

output "ip_range_filter" {
  value = try(module.resource[0].ip_range_filter, null)
}

output "is_virtual_network_filter_enabled" {
  value = try(module.resource[0].is_virtual_network_filter_enabled, null)
}

output "key_vault_key_id" {
  value = try(module.resource[0].key_vault_key_id, null)
}

output "kind" {
  value = try(module.resource[0].kind, null)
}

output "local_authentication_disabled" {
  value = try(module.resource[0].local_authentication_disabled, null)
}

output "location" {
  value = try(module.resource[0].location, null)
}

output "minimal_tls_version" {
  value = try(module.resource[0].minimal_tls_version, null)
}

output "mongo_databases" {
  value = try(module.resource[0].mongo_databases, null)
}

output "mongo_server_version" {
  value = try(module.resource[0].mongo_server_version, null)
}

output "multiple_write_locations_enabled" {
  value = try(module.resource[0].multiple_write_locations_enabled, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "network_acl_bypass_for_azure_services" {
  value = try(module.resource[0].network_acl_bypass_for_azure_services, null)
}

output "network_acl_bypass_ids" {
  value = try(module.resource[0].network_acl_bypass_ids, null)
}

output "offer_type" {
  value = try(module.resource[0].offer_type, null)
}

output "partition_merge_enabled" {
  value = try(module.resource[0].partition_merge_enabled, null)
}

output "public_network_access_enabled" {
  value = try(module.resource[0].public_network_access_enabled, null)
}

output "read_endpoints" {
  value = try(module.resource[0].read_endpoints, null)
}

output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
}

output "resource_diagnostic_settings" {
  value = try(module.resource[0].resource_diagnostic_settings, null)
}

output "resource_group_name" {
  value = try(module.resource[0].resource_group_name, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_locks" {
  value = try(module.resource[0].resource_locks, null)
}

output "resource_private_endpoints" {
  value = try(module.resource[0].resource_private_endpoints, null)
}

output "resource_private_endpoints_application_security_group_association" {
  value = try(module.resource[0].resource_private_endpoints_application_security_group_association, null)
}

output "resource_role_assignments" {
  value = try(module.resource[0].resource_role_assignments, null)
}

output "sql_databases" {
  value = try(module.resource[0].sql_databases, null)
}

output "sql_dedicated_gateway" {
  value = try(module.resource[0].sql_dedicated_gateway, null)
}

output "tags" {
  value = try(module.resource[0].tags, null)
}

output "virtual_network_rule" {
  value = try(module.resource[0].virtual_network_rule, null)
}

output "write_endpoints" {
  value = try(module.resource[0].write_endpoints, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}
