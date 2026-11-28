# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-security/tree/v0.2.4/vaults
# Commit: e4fd40c4e7b86525ea5af53d32806d6d81761966
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "vaults")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

# Upstream aliases use this unit's standard provider; IAM operations belong in the home-region unit.
module "resource" {
  source                  = "../upstream/terraform-oci-modules-security/vaults"
  count                   = module.label.enabled ? 1 : 0
  providers               = { oci = oci, oci.home = oci }
  vaults_configuration    = var.vaults_configuration == null ? null : merge(var.vaults_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.vaults_configuration.default_freeform_tags, {})) })
  compartments_dependency = var.compartments_dependency
  vaults_dependency       = var.vaults_dependency
  enable_output           = var.enable_output
  module_name             = var.module_name
}
