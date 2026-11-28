# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/dns_zone
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "dns-zone")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_dns_zone" "this" {
  count           = module.label.enabled ? 1 : 0
  compartment_id  = var.compartment_id
  defined_tags    = var.defined_tags
  dnssec_state    = var.dnssec_state
  freeform_tags   = module.label.tags
  name            = var.name
  resolution_mode = var.resolution_mode
  scope           = var.scope
  view_id         = var.view_id
  zone_type       = var.zone_type
  dynamic "external_downstreams" {
    for_each = var.external_downstreams
    content {
      address     = external_downstreams.value.address
      port        = external_downstreams.value.port
      tsig_key_id = external_downstreams.value.tsig_key_id
    }
  }
  dynamic "external_masters" {
    for_each = var.external_masters
    content {
      address     = external_masters.value.address
      port        = external_masters.value.port
      tsig_key_id = external_masters.value.tsig_key_id
    }
  }
  dynamic "timeouts" {
    for_each = var.timeouts == null ? [] : [var.timeouts]
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}
