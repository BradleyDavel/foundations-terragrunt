# Upstream: https://github.com/terraform-google-modules/terraform-google-kubernetes-engine/tree/v47.0.0/modules/workload-identity
# Commit: a19597ac18ad833d224448e2954df93095b8ce9d
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "workload-identity")
  id_length_limit = 30
  include_tenant  = false
}

module "resource" {
  source                              = "../upstream/terraform-google-kubernetes-engine/modules/workload-identity"
  count                               = module.label.enabled ? 1 : 0
  name                                = module.label.id
  project_id                          = var.project_id
  gcp_sa_name                         = var.gcp_sa_name
  use_existing_gcp_sa                 = var.use_existing_gcp_sa
  cluster_name                        = var.cluster_name
  location                            = var.location
  k8s_sa_name                         = var.k8s_sa_name
  k8s_sa_project_id                   = var.k8s_sa_project_id
  namespace                           = var.namespace
  use_existing_k8s_sa                 = var.use_existing_k8s_sa
  annotate_k8s_sa                     = var.annotate_k8s_sa
  automount_service_account_token     = var.automount_service_account_token
  image_pull_secrets                  = var.image_pull_secrets
  roles                               = var.roles
  impersonate_service_account         = var.impersonate_service_account
  use_existing_context                = var.use_existing_context
  module_depends_on                   = var.module_depends_on
  additional_projects                 = var.additional_projects
  gcp_sa_display_name                 = var.gcp_sa_display_name
  gcp_sa_description                  = var.gcp_sa_description
  gcp_sa_create_ignore_already_exists = var.gcp_sa_create_ignore_already_exists
}
