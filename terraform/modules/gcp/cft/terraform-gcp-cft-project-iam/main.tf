# Upstream: https://github.com/terraform-google-modules/terraform-google-iam/tree/v8.3.0/modules/projects_iam
# Commit: 9b9eacfa2b4f849b5ef183cf5124b1e72aa72363
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "project-iam")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source               = "../upstream/terraform-google-iam/modules/projects_iam"
  count                = module.label.enabled ? 1 : 0
  projects             = var.projects
  mode                 = var.mode
  bindings             = var.bindings
  conditional_bindings = var.conditional_bindings
}
