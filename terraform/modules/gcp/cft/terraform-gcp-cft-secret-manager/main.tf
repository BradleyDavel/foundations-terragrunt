# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-secret-manager/tree/v0.10.0
# Commit: 77fca80ccd6a443fe90aa0ff065b327d16dc20cf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "secret-manager")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                   = "../upstream/terraform-google-secret-manager"
  count                    = module.label.enabled ? 1 : 0
  project_id               = var.project_id
  secrets                  = var.secrets
  user_managed_replication = var.user_managed_replication
  automatic_replication    = var.automatic_replication
  topics                   = var.topics
  labels                   = { for secret in var.secrets : secret.name => merge(module.label.labels, lookup(var.labels, secret.name, {})) }
  add_kms_permissions      = var.add_kms_permissions
  add_pubsub_permissions   = var.add_pubsub_permissions
  secret_accessors_list    = var.secret_accessors_list
  version_destroy_ttl      = var.version_destroy_ttl
}
