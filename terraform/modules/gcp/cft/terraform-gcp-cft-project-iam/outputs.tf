output "projects" {
  value       = one(module.resource[*].projects)
  description = "Projects wich received bindings."
}

output "roles" {
  value       = one(module.resource[*].roles)
  description = "Roles which were assigned to members."
}

output "members" {
  value       = one(module.resource[*].members)
  description = "Members which were bound to projects."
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
