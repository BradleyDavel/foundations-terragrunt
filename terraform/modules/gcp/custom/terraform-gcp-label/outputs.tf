output "id" {
  description = "Lowercase GCP identifier with a letter prefix and resource-specific length limit."
  value       = module.this.enabled ? local.id : null
  precondition {
    condition     = !module.this.enabled || local.base_id != ""
    error_message = "An enabled naming context must supply a component name."
  }
}

output "labels" {
  value = local.labels
  precondition {
    condition     = length(local.labels) <= 64
    error_message = "GCP resources support at most 64 labels."
  }
}

output "context" {
  value = module.this.context
}

output "enabled" {
  value = module.this.enabled
}
