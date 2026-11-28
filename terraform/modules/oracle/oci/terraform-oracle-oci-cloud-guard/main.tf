# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-security/tree/v0.2.4/cloud-guard
# Commit: e4fd40c4e7b86525ea5af53d32806d6d81761966
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "cloud-guard")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                    = "../upstream/terraform-oci-modules-security/cloud-guard"
  count                     = module.label.enabled ? 1 : 0
  cloud_guard_configuration = var.cloud_guard_configuration == null ? null : merge(var.cloud_guard_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.cloud_guard_configuration.default_freeform_tags, {})) })
  tenancy_ocid              = var.tenancy_ocid
  enable_output             = var.enable_output
  module_name               = var.module_name
  compartments_dependency   = var.compartments_dependency
  detector_recipes_order    = var.detector_recipes_order
  responder_recipes_order   = var.responder_recipes_order
}
