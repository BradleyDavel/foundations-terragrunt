# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/vault_secret
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.secret_name, try(var.naming_context.name, null), "secret")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_vault_secret" "this" {
  count                  = module.label.enabled ? 1 : 0
  compartment_id         = var.compartment_id
  defined_tags           = var.defined_tags
  description            = var.description
  enable_auto_generation = var.enable_auto_generation
  freeform_tags          = module.label.tags
  key_id                 = var.key_id
  metadata               = var.metadata
  secret_name            = module.label.id
  vault_id               = var.vault_id
  dynamic "replication_config" {
    for_each = var.replication_config
    content {
      is_write_forward_enabled = replication_config.value.is_write_forward_enabled
      dynamic "replication_targets" {
        for_each = replication_config.value.replication_targets
        content {
          target_key_id   = replication_targets.value.target_key_id
          target_region   = replication_targets.value.target_region
          target_vault_id = replication_targets.value.target_vault_id
        }
      }
    }
  }
  dynamic "rotation_config" {
    for_each = var.rotation_config
    content {
      is_scheduled_rotation_enabled = rotation_config.value.is_scheduled_rotation_enabled
      rotation_interval             = rotation_config.value.rotation_interval
      dynamic "target_system_details" {
        for_each = rotation_config.value.target_system_details
        content {
          adb_id             = target_system_details.value.adb_id
          function_id        = target_system_details.value.function_id
          target_system_type = target_system_details.value.target_system_type
        }
      }
    }
  }
  dynamic "secret_content" {
    for_each = var.secret_content
    content {
      content      = secret_content.value.content
      content_type = secret_content.value.content_type
      name         = secret_content.value.name
      stage        = secret_content.value.stage
    }
  }
  dynamic "secret_generation_context" {
    for_each = var.secret_generation_context
    content {
      generation_template = secret_generation_context.value.generation_template
      generation_type     = secret_generation_context.value.generation_type
      passphrase_length   = secret_generation_context.value.passphrase_length
      secret_template     = secret_generation_context.value.secret_template
    }
  }
  dynamic "secret_rules" {
    for_each = var.secret_rules
    content {
      is_enforced_on_deleted_secret_versions        = secret_rules.value.is_enforced_on_deleted_secret_versions
      is_secret_content_retrieval_blocked_on_expiry = secret_rules.value.is_secret_content_retrieval_blocked_on_expiry
      rule_type                                     = secret_rules.value.rule_type
      secret_version_expiry_interval                = secret_rules.value.secret_version_expiry_interval
      time_of_absolute_expiry                       = secret_rules.value.time_of_absolute_expiry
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
