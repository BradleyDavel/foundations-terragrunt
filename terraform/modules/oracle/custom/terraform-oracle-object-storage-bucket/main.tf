# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/objectstorage_bucket
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "object-storage-bucket")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = true
}

resource "oci_objectstorage_bucket" "this" {
  count                 = module.label.enabled ? 1 : 0
  access_type           = var.access_type
  auto_tiering          = var.auto_tiering
  bucket_scope          = var.bucket_scope
  compartment_id        = var.compartment_id
  defined_tags          = var.defined_tags
  freeform_tags         = module.label.tags
  is_bucket_key_enabled = var.is_bucket_key_enabled
  kms_key_id            = var.kms_key_id
  metadata              = var.metadata
  name                  = module.label.id
  namespace             = var.namespace
  object_events_enabled = var.object_events_enabled
  storage_tier          = var.storage_tier
  versioning            = var.versioning
  dynamic "retention_rules" {
    for_each = var.retention_rules
    content {
      display_name     = retention_rules.value.display_name
      time_rule_locked = retention_rules.value.time_rule_locked
      dynamic "duration" {
        for_each = retention_rules.value.duration
        content {
          time_amount = duration.value.time_amount
          time_unit   = duration.value.time_unit
        }
      }
    }
  }
  dynamic "timeouts" {
    for_each = var.timeouts == null ? [] : [var.timeouts]
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}
