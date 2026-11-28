output "self_link" {
  value       = one(module.resource[*].self_link)
  description = "Self-link of managed instance group"
}

output "instance_group" {
  value       = one(module.resource[*].instance_group)
  description = "Instance-group url of managed instance group"
}

output "instance_group_manager" {
  value       = one(module.resource[*].instance_group_manager)
  description = "An instance of google_compute_region_instance_group_manager of the instance group."
}

output "health_check_self_links" {
  value       = one(module.resource[*].health_check_self_links)
  description = "All self_links of healthchecks created for the instance group."
}

output "apphub_workload_uri" {
  value       = one(module.resource[*].apphub_workload_uri)
  description = "Workload URI in CAIS style to be used by Apphub."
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
