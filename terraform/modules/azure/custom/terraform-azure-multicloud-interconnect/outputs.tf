output "id" {
  value = try(azapi_resource.this[0].id, null)
}
output "activation_key" {
  description = "Azure-generated activation key, if returned by the API; redeem it in the peer cloud."
  value       = try(azapi_resource.this[0].output.properties.activationKey, null)
  sensitive   = true
}
output "peering_ids" {
  description = "Provisioned peering IDs for connecting an existing ExpressRoute virtual network gateway."
  value       = try({ for peering in azapi_resource.this[0].output.properties.peerings : peering.name => peering.id }, {})
}
output "provisioning_state" {
  value = try(azapi_resource.this[0].output.properties.provisioningState, null)
}
output "label_id" {
  value = module.label.id
}
output "label_tags" {
  value = module.label.tags
}
