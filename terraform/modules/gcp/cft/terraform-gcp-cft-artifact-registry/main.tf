# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-artifact-registry/tree/v0.9.0
# Commit: 97bcd1e525eccf9977f0c35e83b87b3b0ea97310
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.repository_id, try(var.naming_context.name, null), "artifact-registry")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                    = "../upstream/terraform-google-artifact-registry"
  count                     = module.label.enabled ? 1 : 0
  project_id                = var.project_id
  repository_id             = module.label.id
  location                  = var.location
  format                    = var.format
  mode                      = var.mode
  description               = var.description
  labels                    = module.label.labels
  kms_key_name              = var.kms_key_name
  docker_config             = var.docker_config
  maven_config              = var.maven_config
  virtual_repository_config = var.virtual_repository_config
  remote_repository_config  = var.remote_repository_config
  cleanup_policy_dry_run    = var.cleanup_policy_dry_run
  cleanup_policies          = var.cleanup_policies
  enable_vpcsc_policy       = var.enable_vpcsc_policy
  vpcsc_policy              = var.vpcsc_policy
  members                   = var.members
}
