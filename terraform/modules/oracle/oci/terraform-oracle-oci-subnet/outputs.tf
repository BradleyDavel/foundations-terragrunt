output "subnet_id" {
  value = one(module.resource[*].subnet_id)
}
output "all_attributes" {
  value = one(module.resource[*].all_attributes)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
