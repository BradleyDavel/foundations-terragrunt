# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-networking/tree/v0.9.1/modules/l7_load_balancers
# Commit: 70c1d8e55a41ddca3838616ef83c2051a96372af
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "load-balancer")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                          = "../upstream/terraform-oci-modules-networking/modules/l7_load_balancers"
  count                           = module.label.enabled ? 1 : 0
  l7_load_balancers_configuration = var.l7_load_balancers_configuration
  module_name                     = var.module_name
  compartments_dependency         = var.compartments_dependency
  network_dependency              = var.network_dependency
}
