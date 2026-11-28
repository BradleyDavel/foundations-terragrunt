# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-drg/tree/v1.0.6
# Commit: 433faf0339037140ac93a2fc2bd3182151b9152a
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.drg_display_name, try(var.naming_context.name, null), "drg")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                     = "../upstream/terraform-oci-drg"
  count                      = module.label.enabled ? 1 : 0
  compartment_id             = var.compartment_id
  drg_compartment_id         = var.drg_compartment_id
  label_prefix               = var.label_prefix
  freeform_tags              = module.label.tags
  defined_tags               = var.defined_tags
  drg_display_name           = module.label.id
  drg_vcn_attachments        = var.drg_vcn_attachments
  drg_id                     = var.drg_id
  remote_peering_connections = var.remote_peering_connections
}
