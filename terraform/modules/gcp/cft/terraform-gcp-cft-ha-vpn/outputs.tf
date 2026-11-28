output "gateway" {
  value       = one(module.resource[*].gateway)
  description = "HA VPN gateway resource."
}

output "external_gateway" {
  value       = one(module.resource[*].external_gateway)
  description = "External VPN gateway resource."
}

output "name" {
  value       = one(module.resource[*].name)
  description = "VPN gateway name."
}

output "router" {
  value       = one(module.resource[*].router)
  description = "Router resource (only if auto-created)."
}

output "router_name" {
  value       = one(module.resource[*].router_name)
  description = "Router name."
}

output "self_link" {
  value       = one(module.resource[*].self_link)
  description = "HA VPN gateway self link."
}

output "tunnels" {
  value       = one(module.resource[*].tunnels)
  description = "VPN tunnel resources."
  sensitive   = true
}

output "tunnel_names" {
  value       = one(module.resource[*].tunnel_names)
  description = "VPN tunnel names."
}

output "tunnel_self_links" {
  value       = one(module.resource[*].tunnel_self_links)
  description = "VPN tunnel self links."
  sensitive   = true
}

output "random_secret" {
  value       = one(module.resource[*].random_secret)
  description = "Generated secret."
  sensitive   = true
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
