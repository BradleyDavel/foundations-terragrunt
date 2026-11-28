# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-security/tree/v0.2.4/bastion
# Commit: e4fd40c4e7b86525ea5af53d32806d6d81761966
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "bastion")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-modules-security/bastion"
  count                   = module.label.enabled ? 1 : 0
  bastions_configuration  = var.bastions_configuration == null ? null : merge(var.bastions_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.bastions_configuration.default_freeform_tags, {})) })
  sessions_configuration  = var.sessions_configuration
  enable_output           = var.enable_output
  module_name             = var.module_name
  compartments_dependency = var.compartments_dependency
  network_dependency      = var.network_dependency
  instances_dependency    = var.instances_dependency
  endpoints_dependency    = var.endpoints_dependency
}
