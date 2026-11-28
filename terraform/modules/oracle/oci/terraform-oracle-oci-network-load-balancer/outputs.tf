output "nlbs" {
  value       = one(module.resource[*].nlbs)
  description = "The Network Load Balancers (NLBs)."
}
output "nlb_listeners" {
  value       = one(module.resource[*].nlb_listeners)
  description = "The NLB listeners."
}
output "nlb_backend_sets" {
  value       = one(module.resource[*].nlb_backend_sets)
  description = "The NLB backend sets."
}
output "nlb_backends" {
  value       = one(module.resource[*].nlb_backends)
  description = "The NLB backends."
}
output "nlbs_primary_private_ips" {
  value       = one(module.resource[*].nlbs_primary_private_ips)
  description = "The NLBs primary private IP addresses."
}
output "route_target_private_ips" {
  value       = one(module.resource[*].route_target_private_ips)
  description = "The NLBs primary private IP addresses, available after their listeners, backend sets, and configured backends are created."
}
output "nlbs_public_ips" {
  value       = one(module.resource[*].nlbs_public_ips)
  description = "The NLBs public IP addresses."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
