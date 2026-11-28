# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/apigateway_gateway
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "api-gateway")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_apigateway_gateway" "this" {
  count                      = module.label.enabled ? 1 : 0
  certificate_id             = var.certificate_id
  compartment_id             = var.compartment_id
  defined_tags               = var.defined_tags
  display_name               = module.label.id
  endpoint_type              = var.endpoint_type
  freeform_tags              = module.label.tags
  ip_mode                    = var.ip_mode
  is_lock_override           = var.is_lock_override
  network_security_group_ids = var.network_security_group_ids
  subnet_id                  = var.subnet_id
  dynamic "ca_bundles" {
    for_each = var.ca_bundles
    content {
      ca_bundle_id             = ca_bundles.value.ca_bundle_id
      certificate_authority_id = ca_bundles.value.certificate_authority_id
      type                     = ca_bundles.value.type
    }
  }
  dynamic "ipv4address_configuration" {
    for_each = var.ipv4address_configuration
    content {
      reserved_ip_ids = ipv4address_configuration.value.reserved_ip_ids
    }
  }
  dynamic "ipv6address_configuration" {
    for_each = var.ipv6address_configuration
    content {
      addresses    = ipv6address_configuration.value.addresses
      subnet_cidrs = ipv6address_configuration.value.subnet_cidrs
    }
  }
  dynamic "locks" {
    for_each = var.locks
    content {
      message = locks.value.message
      type    = locks.value.type
    }
  }
  dynamic "response_cache_details" {
    for_each = var.response_cache_details
    content {
      authentication_secret_id             = response_cache_details.value.authentication_secret_id
      authentication_secret_version_number = response_cache_details.value.authentication_secret_version_number
      connect_timeout_in_ms                = response_cache_details.value.connect_timeout_in_ms
      is_ssl_enabled                       = response_cache_details.value.is_ssl_enabled
      is_ssl_verify_disabled               = response_cache_details.value.is_ssl_verify_disabled
      read_timeout_in_ms                   = response_cache_details.value.read_timeout_in_ms
      send_timeout_in_ms                   = response_cache_details.value.send_timeout_in_ms
      type                                 = response_cache_details.value.type
      dynamic "servers" {
        for_each = response_cache_details.value.servers
        content {
          host = servers.value.host
          port = servers.value.port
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
