# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/v1.3.0/autonomous-database
# Commit: 15981ceba85ece128702172445015b344d116e36
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "autonomous-database")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

# Upstream aliases use this unit's standard provider; IAM operations belong in the home-region unit.
module "resource" {
  source                             = "../upstream/terraform-oci-modules-oracle-database/autonomous-database"
  count                              = module.label.enabled ? 1 : 0
  providers                          = { oci = oci, oci.home = oci }
  tenancy_ocid                       = var.tenancy_ocid
  autonomous_databases_configuration = var.autonomous_databases_configuration == null ? null : merge(var.autonomous_databases_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.autonomous_databases_configuration.default_freeform_tags, {})) })
  enable_output                      = var.enable_output
  module_name                        = var.module_name
  compartments_dependency            = var.compartments_dependency
  network_dependency                 = var.network_dependency
  secrets_dependency                 = var.secrets_dependency
  kms_dependency                     = var.kms_dependency
  vaults_dependency                  = var.vaults_dependency
  databases_dependency               = var.databases_dependency
}
