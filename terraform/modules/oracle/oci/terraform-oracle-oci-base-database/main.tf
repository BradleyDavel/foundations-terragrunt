# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/v1.3.0/base-database
# Commit: 15981ceba85ece128702172445015b344d116e36
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "base-database")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                      = "../upstream/terraform-oci-modules-oracle-database/base-database"
  count                       = module.label.enabled ? 1 : 0
  tenancy_ocid                = var.tenancy_ocid
  db_systems_configuration    = var.db_systems_configuration == null ? null : merge(var.db_systems_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.db_systems_configuration.default_freeform_tags, {})) })
  compartments_dependency     = var.compartments_dependency
  network_dependency          = var.network_dependency
  kms_dependency              = var.kms_dependency
  secrets_dependency          = var.secrets_dependency
  recovery_service_dependency = var.recovery_service_dependency
  enable_output               = var.enable_output
  module_name                 = var.module_name
}
