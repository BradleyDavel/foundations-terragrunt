# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/queue_queue
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "queue")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_queue_queue" "this" {
  count                            = module.label.enabled ? 1 : 0
  channel_consumption_limit        = var.channel_consumption_limit
  compartment_id                   = var.compartment_id
  custom_encryption_key_id         = var.custom_encryption_key_id
  dead_letter_queue_delivery_count = var.dead_letter_queue_delivery_count
  defined_tags                     = var.defined_tags
  display_name                     = module.label.id
  freeform_tags                    = module.label.tags
  purge_trigger                    = var.purge_trigger
  purge_type                       = var.purge_type
  retention_in_seconds             = var.retention_in_seconds
  timeout_in_seconds               = var.timeout_in_seconds
  visibility_in_seconds            = var.visibility_in_seconds
  dynamic "capabilities" {
    for_each = var.capabilities
    content {
      is_primary_consumer_group_enabled                       = capabilities.value.is_primary_consumer_group_enabled
      primary_consumer_group_dead_letter_queue_delivery_count = capabilities.value.primary_consumer_group_dead_letter_queue_delivery_count
      primary_consumer_group_display_name                     = capabilities.value.primary_consumer_group_display_name
      primary_consumer_group_filter                           = capabilities.value.primary_consumer_group_filter
      type                                                    = capabilities.value.type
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
