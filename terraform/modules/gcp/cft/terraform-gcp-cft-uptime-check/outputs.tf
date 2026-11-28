output "uptime_check_id" {
  value       = one(module.resource[*].uptime_check_id)
  description = "The id of the uptime check."
}

output "alert_policy_id" {
  value       = one(module.resource[*].alert_policy_id)
  description = "The id of the alert policy."
}

output "notification_channel_ids" {
  value       = one(module.resource[*].notification_channel_ids)
  description = "The ids of the notification channels"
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
