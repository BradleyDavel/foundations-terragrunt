output "ncc_hub" {
  value       = one(module.resource[*].ncc_hub)
  description = "The NCC Hub object"
}

output "vpc_spokes" {
  value       = one(module.resource[*].vpc_spokes)
  description = "All vpc spoke objects"
}

output "producer_vpc_network_spoke" {
  value       = one(module.resource[*].producer_vpc_network_spoke)
  description = "All producer network vpc spoke objects"
}

output "hybrid_spokes" {
  value       = one(module.resource[*].hybrid_spokes)
  description = "All hybrid spoke objects"
}

output "router_appliance_spokes" {
  value       = one(module.resource[*].router_appliance_spokes)
  description = "All router appliance spoke objects"
}

output "spokes" {
  value       = one(module.resource[*].spokes)
  description = "All spoke objects prefixed with the type of spoke (vpc, hybrid, appliance)"
}

output "groups" {
  value       = one(module.resource[*].groups)
  description = "All group objects"
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  description = "GCP metadata labels; these are distinct from Compute Engine network tags."
  value       = module.label.labels
}
