output "configuration" {
  value       = one(module.resource[*].configuration)
  description = "Cloud Guard configuration information."
}
output "targets" {
  value       = one(module.resource[*].targets)
  description = "Cloud Guard target information."
}
output "cloned_configuration_detector_recipe" {
  value       = one(module.resource[*].cloned_configuration_detector_recipe)
  description = "Cloned Cloud Guard configuration detector recipe."
}
output "cloned_activity_detector_recipe" {
  value       = one(module.resource[*].cloned_activity_detector_recipe)
  description = "Cloned Cloud Guard activity detector recipe."
}
output "cloned_threat_detector_recipe" {
  value       = one(module.resource[*].cloned_threat_detector_recipe)
  description = "Cloned Cloud Guard threat detector recipe."
}
output "cloned_responder_recipe" {
  value       = one(module.resource[*].cloned_responder_recipe)
  description = "Cloned Cloud Guard responder recipe."
}
output "existing_targets" {
  value = one(module.resource[*].existing_targets)
}
output "actual_targets" {
  value = one(module.resource[*].actual_targets)
}
output "ignored_targets" {
  value = one(module.resource[*].ignored_targets)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
