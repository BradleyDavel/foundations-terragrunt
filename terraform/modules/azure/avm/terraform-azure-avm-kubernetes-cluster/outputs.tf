output "agentpool_resource_ids" {
  value = try(module.resource[0].agentpool_resource_ids, null)
}

output "namespace_resource_ids" {
  value = try(module.resource[0].namespace_resource_ids, null)
}

output "azure_portal_fqdn" {
  value = try(module.resource[0].azure_portal_fqdn, null)
}

output "cluster_ca_certificate" {
  value = try(module.resource[0].cluster_ca_certificate, null)
}

output "current_kubernetes_version" {
  value = try(module.resource[0].current_kubernetes_version, null)
}

output "data_collection_endpoint_id" {
  value = try(module.resource[0].data_collection_endpoint_id, null)
}

output "data_collection_endpoint_name" {
  value = try(module.resource[0].data_collection_endpoint_name, null)
}

output "fqdn" {
  value = try(module.resource[0].fqdn, null)
}

output "identity_principal_id" {
  value = try(module.resource[0].identity_principal_id, null)
}

output "identity_tenant_id" {
  value = try(module.resource[0].identity_tenant_id, null)
}

output "ingress_app_object_id" {
  value = try(module.resource[0].ingress_app_object_id, null)
}

output "ingress_profile_application_load_balancer_identity" {
  value = try(module.resource[0].ingress_profile_application_load_balancer_identity, null)
}

output "ingress_profile_web_app_routing_identity" {
  value = try(module.resource[0].ingress_profile_web_app_routing_identity, null)
}

output "key_vault_secrets_provider_identity" {
  value = try(module.resource[0].key_vault_secrets_provider_identity, null)
}

output "kube_admin_config" {
  value     = try(module.resource[0].kube_admin_config, null)
  sensitive = true
}

output "kube_config" {
  value     = try(module.resource[0].kube_config, null)
  sensitive = true
}

output "kubelet_identity" {
  value = try(module.resource[0].kubelet_identity, null)
}

output "max_agent_pools" {
  value = try(module.resource[0].max_agent_pools, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "network_profile_load_balancer_profile_effective_outbound_ips" {
  value = try(module.resource[0].network_profile_load_balancer_profile_effective_outbound_ips, null)
}

output "network_profile_nat_gateway_profile_effective_outbound_ips" {
  value = try(module.resource[0].network_profile_nat_gateway_profile_effective_outbound_ips, null)
}

output "node_resource_group_id" {
  value = try(module.resource[0].node_resource_group_id, null)
}

output "node_resource_group_name" {
  value = try(module.resource[0].node_resource_group_name, null)
}

output "oidc_issuer_profile_issuer_url" {
  value = try(module.resource[0].oidc_issuer_profile_issuer_url, null)
}

output "private_fqdn" {
  value = try(module.resource[0].private_fqdn, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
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
