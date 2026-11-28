# Upstream: https://github.com/terraform-google-modules/terraform-google-cloud-storage/tree/v12.4.1/modules/simple_bucket
# Commit: c7effc0be0f4de78ae45d8d9d426f8478cc397ca
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "storage-bucket")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = true
}

module "resource" {
  source                     = "../upstream/terraform-google-cloud-storage/modules/simple_bucket"
  count                      = module.label.enabled ? 1 : 0
  project_id                 = var.project_id
  location                   = var.location
  name                       = module.label.id
  force_destroy              = var.force_destroy
  iam_members                = var.iam_members
  storage_class              = var.storage_class
  labels                     = module.label.labels
  bucket_policy_only         = var.bucket_policy_only
  versioning                 = var.versioning
  autoclass                  = var.autoclass
  hierarchical_namespace     = var.hierarchical_namespace
  retention_policy           = var.retention_policy
  custom_placement_config    = var.custom_placement_config
  cors                       = var.cors
  encryption                 = var.encryption
  lifecycle_rules            = var.lifecycle_rules
  log_bucket                 = var.log_bucket
  log_object_prefix          = var.log_object_prefix
  website                    = var.website
  public_access_prevention   = var.public_access_prevention
  soft_delete_policy         = var.soft_delete_policy
  internal_encryption_config = var.internal_encryption_config
  ip_filter                  = var.ip_filter
}
