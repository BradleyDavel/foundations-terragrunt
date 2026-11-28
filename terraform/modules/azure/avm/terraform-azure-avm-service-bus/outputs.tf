output "resource" {
  value     = try(module.resource[0].resource, null)
  sensitive = true
}

output "resource_authorization_rules" {
  value     = try(module.resource[0].resource_authorization_rules, null)
  sensitive = true
}

output "resource_diagnostic_settings" {
  value = try(module.resource[0].resource_diagnostic_settings, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_locks" {
  value = try(module.resource[0].resource_locks, null)
}

output "resource_private_endpoints" {
  value = try(module.resource[0].resource_private_endpoints, null)
}

output "resource_private_endpoints_application_security_group_association" {
  value = try(module.resource[0].resource_private_endpoints_application_security_group_association, null)
}

output "resource_queues" {
  value = try(module.resource[0].resource_queues, null)
}

output "resource_queues_authorization_rules" {
  value     = try(module.resource[0].resource_queues_authorization_rules, null)
  sensitive = true
}

output "resource_role_assignments" {
  value = try(module.resource[0].resource_role_assignments, null)
}

output "resource_topics" {
  value = try(module.resource[0].resource_topics, null)
}

output "resource_topics_authorization_rules" {
  value     = try(module.resource[0].resource_topics_authorization_rules, null)
  sensitive = true
}

output "resource_topics_subscriptions" {
  value = try(module.resource[0].resource_topics_subscriptions, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}
