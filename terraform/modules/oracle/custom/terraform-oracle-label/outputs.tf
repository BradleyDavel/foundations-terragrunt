output "id" { value = module.this.id }
output "tags" {
  value = module.this.tags
  precondition {
    condition     = !module.this.enabled || length(module.this.tags) <= 10
    error_message = "OCI permits at most ten free-form tags per resource; use defined_tags for additional governed metadata."
  }
}
output "context" { value = module.this.context }
output "enabled" { value = module.this.enabled }
