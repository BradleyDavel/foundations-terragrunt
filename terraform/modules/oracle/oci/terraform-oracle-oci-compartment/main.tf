# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-iam/tree/v2.0.4/modules/iam-compartment
# Commit: a160d5f1a0e466b3e613f7312a9a4c511460b647
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.compartment_name, try(var.naming_context.name, null), "compartment")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-oci-iam/modules/iam-compartment"
  count                   = module.label.enabled ? 1 : 0
  tenancy_ocid            = var.tenancy_ocid
  compartment_id          = var.compartment_id
  compartment_name        = module.label.id
  compartment_description = var.compartment_description
  compartment_create      = var.compartment_create
  enable_delete           = var.enable_delete
}
