# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-observability/tree/v0.3.0/logging
# Commit: 0a3a3a2c70a2a8c34c3a0bbdafb5595389b9806f
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "logging")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-modules-observability/logging"
  count                   = module.label.enabled ? 1 : 0
  tenancy_ocid            = var.tenancy_ocid
  logging_configuration   = var.logging_configuration == null ? null : merge(var.logging_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.logging_configuration.default_freeform_tags, {})) })
  enable_output           = var.enable_output
  module_name             = var.module_name
  compartments_dependency = var.compartments_dependency
  log_groups_dependency   = var.log_groups_dependency
}
