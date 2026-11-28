# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-cloud-run/tree/v0.34.2/modules/v2
# Commit: 0be2fabb3808cdf730e7bacd178414b13bb2e04a
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.service_name, try(var.naming_context.name, null), "cloud-run")
  labels          = coalesce(var.service_labels, {})
  id_length_limit = 49
  include_tenant  = false
}

module "resource" {
  source                           = "../upstream/terraform-google-cloud-run/modules/v2"
  count                            = module.label.enabled ? 1 : 0
  project_id                       = var.project_id
  location                         = var.location
  service_name                     = module.label.id
  description                      = var.description
  containers                       = var.containers
  node_selector                    = var.node_selector
  gpu_zonal_redundancy_disabled    = var.gpu_zonal_redundancy_disabled
  create_service_account           = var.create_service_account
  service_account_project_roles    = var.service_account_project_roles
  ingress                          = var.ingress
  members                          = var.members
  iap_members                      = var.iap_members
  vpc_access                       = var.vpc_access
  cloud_run_deletion_protection    = var.cloud_run_deletion_protection
  enable_prometheus_sidecar        = var.enable_prometheus_sidecar
  volumes                          = var.volumes
  traffic                          = var.traffic
  service_scaling                  = var.service_scaling
  service_labels                   = module.label.labels
  service_annotations              = var.service_annotations
  client                           = var.client
  launch_stage                     = var.launch_stage
  custom_audiences                 = var.custom_audiences
  binary_authorization             = var.binary_authorization
  revision                         = var.revision
  template_scaling                 = var.template_scaling
  template_labels                  = var.template_labels
  template_annotations             = var.template_annotations
  timeout                          = var.timeout
  service_account                  = var.service_account
  encryption_key                   = var.encryption_key
  max_instance_request_concurrency = var.max_instance_request_concurrency
  session_affinity                 = var.session_affinity
  execution_environment            = var.execution_environment
  verified_domain_name             = var.verified_domain_name
  certificate_mode                 = var.certificate_mode
  force_override                   = var.force_override
  domain_map_labels                = var.domain_map_labels
  domain_map_annotations           = var.domain_map_annotations
}
