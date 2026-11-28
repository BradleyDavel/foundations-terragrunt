# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/datascience_project
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "data-science-project")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_datascience_project" "this" {
  count          = module.label.enabled ? 1 : 0
  compartment_id = var.compartment_id
  defined_tags   = var.defined_tags
  description    = var.description
  display_name   = module.label.id
  freeform_tags  = module.label.tags
  dynamic "timeouts" {
    for_each = var.timeouts == null ? [] : [var.timeouts]
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}
