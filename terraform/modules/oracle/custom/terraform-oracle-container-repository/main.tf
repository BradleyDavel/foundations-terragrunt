# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/artifacts_container_repository
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "container-repository")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_artifacts_container_repository" "this" {
  count              = module.label.enabled ? 1 : 0
  compartment_id     = var.compartment_id
  defined_tags       = var.defined_tags
  display_name       = var.display_name == null ? module.label.id : var.display_name
  freeform_tags      = module.label.tags
  is_immutable       = var.is_immutable
  is_public          = var.is_public
  is_top_level       = var.is_top_level
  multi_region_peers = var.multi_region_peers
  repository_type    = var.repository_type
  upstream_secret_id = var.upstream_secret_id
  upstream_url       = var.upstream_url
  upstream_username  = var.upstream_username
  dynamic "readme" {
    for_each = var.readme
    content {
      content = readme.value.content
      format  = readme.value.format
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
