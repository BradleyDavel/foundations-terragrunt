# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-governance/tree/v0.2.0/budgets
# Commit: 676b3c32b7135bd20a98e7d9548982fb152ce28c
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "budgets")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-modules-governance/budgets"
  count                   = module.label.enabled ? 1 : 0
  tenancy_ocid            = var.tenancy_ocid
  budgets_configuration   = var.budgets_configuration == null ? null : merge(var.budgets_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.budgets_configuration.default_freeform_tags, {})) })
  module_name             = var.module_name
  compartments_dependency = var.compartments_dependency
}
