# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/redis_redis_cluster
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "redis")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_redis_redis_cluster" "this" {
  count                   = module.label.enabled ? 1 : 0
  backup_id               = var.backup_id
  cluster_mode            = var.cluster_mode
  compartment_id          = var.compartment_id
  defined_tags            = var.defined_tags
  display_name            = module.label.id
  freeform_tags           = module.label.tags
  node_count              = var.node_count
  node_memory_in_gbs      = var.node_memory_in_gbs
  nsg_ids                 = var.nsg_ids
  oci_cache_config_set_id = var.oci_cache_config_set_id
  primary_cluster_id      = var.primary_cluster_id
  security_attributes     = var.security_attributes
  shard_count             = var.shard_count
  software_version        = var.software_version
  subnet_id               = var.subnet_id
  dynamic "import_from_object_storage_details" {
    for_each = var.import_from_object_storage_details
    content {
      bucket    = import_from_object_storage_details.value.bucket
      namespace = import_from_object_storage_details.value.namespace
      dynamic "objects" {
        for_each = import_from_object_storage_details.value.objects
        content {
          object = objects.value.object
        }
      }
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
