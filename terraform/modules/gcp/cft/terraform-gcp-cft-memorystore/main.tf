# Upstream: https://github.com/terraform-google-modules/terraform-google-memorystore/tree/v16.4.1
# Commit: 52735dbc257979b1239f8533b54278e1a9f25376
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "memorystore")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-google-memorystore"
  count                   = module.label.enabled ? 1 : 0
  project_id              = var.project_id
  region                  = var.region
  name                    = module.label.id
  display_name            = var.display_name
  tier                    = var.tier
  memory_size_gb          = var.memory_size_gb
  redis_version           = var.redis_version
  connect_mode            = var.connect_mode
  read_replicas_mode      = var.read_replicas_mode
  replica_count           = var.replica_count
  authorized_network      = var.authorized_network
  enable_apis             = var.enable_apis
  location_id             = var.location_id
  alternative_location_id = var.alternative_location_id
  redis_configs           = var.redis_configs
  reserved_ip_range       = var.reserved_ip_range
  secondary_ip_range      = var.secondary_ip_range
  labels                  = module.label.labels
  auth_enabled            = var.auth_enabled
  transit_encryption_mode = var.transit_encryption_mode
  maintenance_policy      = var.maintenance_policy
  customer_managed_key    = var.customer_managed_key
  persistence_config      = var.persistence_config
}
