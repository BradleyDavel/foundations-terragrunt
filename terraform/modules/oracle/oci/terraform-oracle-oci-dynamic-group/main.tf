# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-iam/tree/v2.0.4/modules/iam-dynamic-group
# Commit: a160d5f1a0e466b3e613f7312a9a4c511460b647
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.dynamic_group_name, try(var.naming_context.name, null), "dynamic-group")
  freeform_tags   = {}
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                    = "../upstream/terraform-oci-iam/modules/iam-dynamic-group"
  count                     = module.label.enabled ? 1 : 0
  tenancy_ocid              = var.tenancy_ocid
  dynamic_group_name        = module.label.id
  dynamic_group_description = var.dynamic_group_description
  dynamic_group_create      = var.dynamic_group_create
  matching_rule             = var.matching_rule
  policy_name               = var.policy_name
  policy_description        = var.policy_description
  policy_statements         = var.policy_statements
  policy_compartment_id     = var.policy_compartment_id
}
