# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-networking/tree/v0.9.1/modules/waf
# Commit: 70c1d8e55a41ddca3838616ef83c2051a96372af
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "waf")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-modules-networking/modules/waf"
  count                   = module.label.enabled ? 1 : 0
  waf_configuration       = var.waf_configuration == null ? null : merge(var.waf_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.waf_configuration.default_freeform_tags, {})) })
  compartments_dependency = var.compartments_dependency
}
