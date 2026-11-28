# Upstream: https://github.com/oci-landing-zones/terraform-oci-modules-observability/tree/v0.3.0/service-connectors
# Commit: 0a3a3a2c70a2a8c34c3a0bbdafb5595389b9806f
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "service-connectors")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

# Upstream aliases use this unit's standard provider; IAM operations belong in the home-region unit.
module "resource" {
  source                           = "../upstream/terraform-oci-modules-observability/service-connectors"
  count                            = module.label.enabled ? 1 : 0
  providers                        = { oci = oci, oci.home = oci, oci.secondary_region = oci }
  tenancy_ocid                     = var.tenancy_ocid
  service_connectors_configuration = var.service_connectors_configuration == null ? null : merge(var.service_connectors_configuration, { default_freeform_tags = merge(module.label.tags, coalesce(var.service_connectors_configuration.default_freeform_tags, {})) })
  compartments_dependency          = var.compartments_dependency
  topics_dependency                = var.topics_dependency
  streams_dependency               = var.streams_dependency
  functions_dependency             = var.functions_dependency
  logs_dependency                  = var.logs_dependency
  kms_dependency                   = var.kms_dependency
  enable_output                    = var.enable_output
  module_name                      = var.module_name
}
