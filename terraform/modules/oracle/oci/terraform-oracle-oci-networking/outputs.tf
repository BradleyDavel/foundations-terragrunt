output "provisioned_networking_foundation_resources" {
  value       = one(module.resource[*].provisioned_networking_foundation_resources)
  description = "Provisioned VCNs, subnets, and network security groups that are available before final route table creation and attachment."
}
output "provisioned_networking_resources" {
  value       = one(module.resource[*].provisioned_networking_resources)
  description = "Provisioned networking resources"
}
output "flat_map_of_provisioned_networking_resources" {
  value       = one(module.resource[*].flat_map_of_provisioned_networking_resources)
  description = "Flat map of provisioned networking resources - to facilitate the integration with other networking modules via network dependency mechanism"
}
output "provisioned_vcn_ids" {
  value       = one(module.resource[*].provisioned_vcn_ids)
  description = "A map with the OCIDs of provisioned VCNs"
}
output "provisioned_subnet_ids" {
  value       = one(module.resource[*].provisioned_subnet_ids)
  description = "A map with the OCIDs of provisioned subnets"
}
output "provisioned_security_list_ids" {
  value       = one(module.resource[*].provisioned_security_list_ids)
  description = "A map with the OCIDs of provisioned security lists"
}
output "provisioned_default_security_list_ids" {
  value       = one(module.resource[*].provisioned_default_security_list_ids)
  description = "A map with the OCIDs of provisioned default security lists"
}
output "provisioned_route_table_ids" {
  value       = one(module.resource[*].provisioned_route_table_ids)
  description = "A map with the OCIDs of provisioned route tables"
}
output "provisioned_network_security_group_ids" {
  value       = one(module.resource[*].provisioned_network_security_group_ids)
  description = "A map with the OCIDs of provisioned network security groups"
}
output "provisioned_nat_gateway_ids" {
  value       = one(module.resource[*].provisioned_nat_gateway_ids)
  description = "A map with the OCIDs of provisioned NAT gateways"
}
output "provisioned_local_peering_gateway_ids" {
  value       = one(module.resource[*].provisioned_local_peering_gateway_ids)
  description = "A map with the OCIDs of provisioned local peering gateways"
}
output "provisioned_internet_gateway_ids" {
  value       = one(module.resource[*].provisioned_internet_gateway_ids)
  description = "A map with the OCIDs of provisioned internet gateways"
}
output "provisioned_service_gateway_ids" {
  value       = one(module.resource[*].provisioned_service_gateway_ids)
  description = "A map with the OCIDs of provisioned service gateways"
}
output "provisioned_dynamic_routing_gateway_ids" {
  value       = one(module.resource[*].provisioned_dynamic_routing_gateway_ids)
  description = "A map with the OCIDs of provisioned dynamic routing gateways"
}
output "provisioned_drg_route_table_ids" {
  value       = one(module.resource[*].provisioned_drg_route_table_ids)
  description = "A map with the OCIDs of provisioned DRG route tables"
}
output "provisioned_drg_route_distribution_ids" {
  value       = one(module.resource[*].provisioned_drg_route_distribution_ids)
  description = "A map with the OCIDs of provisioned DRG route distributions"
}
output "provisioned_drg_attachment_ids" {
  value       = one(module.resource[*].provisioned_drg_attachment_ids)
  description = "A map with the OCIDs of provisioned DRG attachments"
}
output "provisioned_dhcp_option_ids" {
  value       = one(module.resource[*].provisioned_dhcp_option_ids)
  description = "A map with the OCIDs of provisioned DHCP options"
}
output "provisioned_public_ip_ids" {
  value       = one(module.resource[*].provisioned_public_ip_ids)
  description = "A map with the OCIDs of provisioned public IPs"
}
output "provisioned_public_ip_pool_ids" {
  value       = one(module.resource[*].provisioned_public_ip_pool_ids)
  description = "A map with the OCIDs of provisioned public IP pools"
}
output "provisioned_private_ip_ids" {
  value       = one(module.resource[*].provisioned_private_ip_ids)
  description = "A map with the OCIDs of provisioned private IPs"
}
output "provisioned_cpe_ids" {
  value       = one(module.resource[*].provisioned_cpe_ids)
  description = "A map with the OCIDs of provisioned customer premises equipments"
}
output "provisioned_ipsec_ids" {
  value       = one(module.resource[*].provisioned_ipsec_ids)
  description = "A map with the OCIDs of provisioned IPSec connections"
}
output "provisioned_virtual_circuit_ids" {
  value       = one(module.resource[*].provisioned_virtual_circuit_ids)
  description = "A map with the OCIDs of provisioned FastConnect virtual circuits"
}
output "provisioned_remote_peering_connection_ids" {
  value       = one(module.resource[*].provisioned_remote_peering_connection_ids)
  description = "A map with the OCIDs of provisioned remote peering connections"
}
output "provisioned_network_firewall_ids" {
  value       = one(module.resource[*].provisioned_network_firewall_ids)
  description = "A map with the OCIDs of provisioned network firewalls"
}
output "provisioned_network_firewall_policy_ids" {
  value       = one(module.resource[*].provisioned_network_firewall_policy_ids)
  description = "A map with the OCIDs of provisioned network firewall policies"
}
output "provisioned_private_service_access_ids" {
  value       = one(module.resource[*].provisioned_private_service_access_ids)
  description = "A map with the OCIDs of provisioned private service access"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
