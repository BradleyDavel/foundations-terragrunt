output "firewall_rules" {
  value       = one(module.resource[*].firewall_rules)
  description = "The created firewall rule resources"
}

output "firewall_rules_ingress_egress" {
  value       = one(module.resource[*].firewall_rules_ingress_egress)
  description = "The created firewall ingress/egress rule resources"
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
