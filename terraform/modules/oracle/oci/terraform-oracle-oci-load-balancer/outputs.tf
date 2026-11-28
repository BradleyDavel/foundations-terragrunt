output "provisioned_l7_load_balancers" {
  value       = one(module.resource[*].provisioned_l7_load_balancers)
  description = "Provisioned l7_load_balancers"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
