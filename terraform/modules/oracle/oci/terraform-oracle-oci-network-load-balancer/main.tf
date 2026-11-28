# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-networking/tree/v0.9.1/modules/nlb
# Commit: 70c1d8e55a41ddca3838616ef83c2051a96372af
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "network-load-balancer")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-modules-networking/modules/nlb"
  count                   = module.label.enabled ? 1 : 0
  nlb_configuration       = var.nlb_configuration == null ? null : merge(var.nlb_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.nlb_configuration.default_freeform_tags, {})) })
  enable_output           = var.enable_output
  module_name             = var.module_name
  compartments_dependency = var.compartments_dependency
  network_dependency      = var.network_dependency
  instances_dependency    = var.instances_dependency
  private_ips_dependency  = var.private_ips_dependency
}
