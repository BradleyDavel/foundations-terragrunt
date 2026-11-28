# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-cloud-functions/tree/v0.9.0
# Commit: 90dc52eaa2815031bf9d338850aa19ca012d6fe0
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.function_name, try(var.naming_context.name, null), "cloud-functions")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                = "../upstream/terraform-google-cloud-functions"
  count                 = module.label.enabled ? 1 : 0
  project_id            = var.project_id
  function_name         = module.label.id
  function_location     = var.function_location
  location              = var.location
  description           = var.description
  labels                = module.label.labels
  runtime               = var.runtime
  entrypoint            = var.entrypoint
  build_env_variables   = var.build_env_variables
  worker_pool           = var.worker_pool
  docker_repository     = var.docker_repository
  storage_source        = var.storage_source
  repo_source           = var.repo_source
  event_trigger         = var.event_trigger
  service_config        = var.service_config
  members               = var.members
  build_service_account = var.build_service_account
}
