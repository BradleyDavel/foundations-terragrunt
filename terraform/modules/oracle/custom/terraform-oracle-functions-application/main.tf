# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/functions_application
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "functions-application")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_functions_application" "this" {
  count                      = module.label.enabled ? 1 : 0
  compartment_id             = var.compartment_id
  config                     = var.config
  defined_tags               = var.defined_tags
  display_name               = module.label.id
  freeform_tags              = module.label.tags
  network_security_group_ids = var.network_security_group_ids
  security_attributes        = var.security_attributes
  shape                      = var.shape
  subnet_ids                 = var.subnet_ids
  syslog_url                 = var.syslog_url
  dynamic "image_policy_config" {
    for_each = var.image_policy_config
    content {
      is_policy_enabled = image_policy_config.value.is_policy_enabled
      dynamic "key_details" {
        for_each = image_policy_config.value.key_details
        content {
          kms_key_id = key_details.value.kms_key_id
        }
      }
    }
  }
  dynamic "logging" {
    for_each = var.logging
    content {
      line_format = logging.value.line_format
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
  dynamic "trace_config" {
    for_each = var.trace_config
    content {
      domain_id  = trace_config.value.domain_id
      is_enabled = trace_config.value.is_enabled
    }
  }
}
