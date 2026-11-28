# Upstream: https://github.com/GoogleCloudPlatform/cloud-foundation-fabric/tree/v58.0.0/modules/firestore
# Commit: 6f8e3dfeaf4219c1505035c5dab72585a38bf025
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "firestore")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source          = "../upstream/cloud-foundation-fabric/modules/firestore"
  count           = module.label.enabled ? 1 : 0
  backup_schedule = var.backup_schedule
  database        = merge(var.database, { name = var.database.name == null ? module.label.id : var.database.name })
  database_create = var.database_create
  documents       = var.documents
  fields          = var.fields
  indexes         = var.indexes
  project_id      = var.project_id
}
