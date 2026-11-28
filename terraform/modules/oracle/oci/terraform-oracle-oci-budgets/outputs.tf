output "budgets" {
  value       = one(module.resource[*].budgets)
  description = "The budgets."
}
output "budget_alert_rules" {
  value       = one(module.resource[*].budget_alert_rules)
  description = "The budget alert rules."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
