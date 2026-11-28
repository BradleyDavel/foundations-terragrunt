variable "ip_range_filter" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "minimal_tls_version" {
  type     = string
  default  = "Tls12"
  nullable = false
}

variable "network_acl_bypass_for_azure_services" {
  type     = bool
  default  = false
  nullable = false
}

variable "network_acl_bypass_resource_ids" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "public_network_access_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "virtual_network_rules" {
  type = set(object({
    subnet_id = string
  }))
  default  = []
  nullable = false
}

variable "access_key_metadata_writes_enabled" {
  type    = bool
  default = false
}

variable "analytical_storage_config" {
  type = object({
    schema_type = string
  })
  default = null
}

variable "analytical_storage_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "automatic_failover_enabled" {
  type     = bool
  default  = true
  nullable = false
}

variable "backup" {
  type = object({
    retention_in_hours  = optional(number, 8)
    interval_in_minutes = optional(number, 240)
    storage_redundancy  = optional(string, "Geo")
    type                = optional(string, "Continuous")
    tier                = optional(string, "Continuous30Days")
  })
  default = {}
}

variable "burst_capacity_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "capabilities" {
  type = set(object({
    name = string
  }))
  default  = []
  nullable = false
}

variable "capacity" {
  type = object({
    total_throughput_limit = optional(number, -1)
  })
  default  = {}
  nullable = false
}

variable "consistency_policy" {
  type = object({
    max_interval_in_seconds = optional(number, 5)
    max_staleness_prefix    = optional(number, 100)
    consistency_level       = optional(string, "BoundedStaleness")
  })
  default  = {}
  nullable = false
}

variable "cors_rule" {
  type = object({
    allowed_headers    = set(string)
    allowed_methods    = set(string)
    allowed_origins    = set(string)
    exposed_headers    = set(string)
    max_age_in_seconds = optional(number, null)
  })
  default = null
}

variable "free_tier_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "geo_locations" {
  type = set(object({
    location          = string
    failover_priority = number
    zone_redundant    = optional(bool, true)
  }))
  default = null
}

variable "local_authentication_disabled" {
  type     = bool
  default  = true
  nullable = false
}

variable "multiple_write_locations_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "partition_merge_enabled" {
  type     = bool
  default  = false
  nullable = false
}

variable "customer_managed_key" {
  type = object({
    key_name              = string
    key_vault_resource_id = string

    key_version = optional(string, null) # Not supported in CosmosDB

    user_assigned_identity = optional(object({
      resource_id = string
    }), null)
  })
  default = null
}

variable "diagnostic_settings" {
  type = map(object({
    name                                     = optional(string, null)
    log_categories                           = optional(set(string), [])
    log_groups                               = optional(set(string), ["allLogs"])
    metric_categories                        = optional(set(string), ["AllMetrics"])
    log_analytics_destination_type           = optional(string, "Dedicated")
    workspace_resource_id                    = optional(string, null)
    storage_account_resource_id              = optional(string, null)
    event_hub_authorization_rule_resource_id = optional(string, null)
    event_hub_name                           = optional(string, null)
    marketplace_partner_resource_id          = optional(string, null)
  }))
  default  = {}
  nullable = false
}

variable "gremlin_databases" {
  type = map(object({
    name = string

    throughput = optional(number, null)

    autoscale_settings = optional(object({
      max_throughput = number
    }), null)

    graphs = optional(map(object({
      name = string

      partition_key_path    = string
      partition_key_version = optional(string, null)
      throughput            = optional(number, null)

      default_ttl            = optional(number, null)
      analytical_storage_ttl = optional(number, null)

      autoscale_settings = optional(object({
        max_throughput = number
      }), null)

      index_policy = optional(object({
        automatic      = optional(bool, true)
        indexing_mode  = string
        included_paths = list(string)
        excluded_paths = list(string)

        composite_index = optional(list(object({
          index = set(object({
            path  = string
            order = string
          }))
        })), null)

        spatial_index = optional(list(object({
          path = string
        })), null)
      }), null)

      conflict_resolution_policy = optional(object({
        mode                          = string
        conflict_resolution_path      = optional(string, null)
        conflict_resolution_procedure = optional(string, null)
      }), null)

      unique_key = optional(object({
        paths = list(string)
      }), null)
    })), {})
  }))
  default  = {}
  nullable = false
}

variable "lock" {
  type = object({
    kind = string
    name = optional(string, null)
  })
  default = null
}

variable "managed_identities" {
  type = object({
    system_assigned            = optional(bool, false)
    user_assigned_resource_ids = optional(set(string), [])
  })
  default  = {}
  nullable = false
}

variable "mongo_databases" {
  type = map(object({
    name = string

    throughput = optional(number, null)

    autoscale_settings = optional(object({
      max_throughput = number
    }), null)

    collections = optional(map(object({
      name = string

      default_ttl_seconds = optional(string, null)
      shard_key           = optional(string, null)
      throughput          = optional(number, null)

      autoscale_settings = optional(object({
        max_throughput = number
      }), null)

      index = optional(object({
        keys   = list(string)
        unique = optional(bool, false)
      }), null)

    })), {})
  }))
  default  = {}
  nullable = false
}

variable "mongo_server_version" {
  type     = string
  default  = "3.6"
  nullable = false
}

variable "private_endpoints" {
  type = map(object({
    subnet_resource_id = string
    subresource_name   = string

    name                                    = optional(string, null)
    private_dns_zone_group_name             = optional(string, "default")
    private_dns_zone_resource_ids           = optional(set(string), [])
    application_security_group_associations = optional(map(string), {})
    private_service_connection_name         = optional(string, null)
    network_interface_name                  = optional(string, null)
    location                                = optional(string, null)
    resource_group_name                     = optional(string, null)

    ip_configurations = optional(map(object({
      name               = string
      private_ip_address = string
    })), {})

    tags = optional(map(string), null)

    lock = optional(object({
      kind = string
      name = optional(string, null)
    }), null)

    role_assignments = optional(map(object({
      role_definition_id_or_name = string
      principal_id               = string

      description                            = optional(string, null)
      skip_service_principal_aad_check       = optional(bool, false)
      delegated_managed_identity_resource_id = optional(string, null)

      principal_type    = optional(string, null) # forced to be here by lint, not supported
      condition         = optional(string, null) # forced to be here by lint, not supported
      condition_version = optional(string, null) # forced to be here by lint, not supported
    })), {})
  }))
  default  = {}
  nullable = false
}

variable "private_endpoints_manage_dns_zone_group" {
  type     = bool
  default  = true
  nullable = false
}

variable "role_assignments" {
  type = map(object({
    role_definition_id_or_name             = string
    principal_id                           = string
    description                            = optional(string, null)
    skip_service_principal_aad_check       = optional(bool, false)
    delegated_managed_identity_resource_id = optional(string, null)

    principal_type    = optional(string, null) # forced to be here by lint, not supported
    condition         = optional(string, null) # forced to be here by lint, not supported
    condition_version = optional(string, null) # forced to be here by lint, not supported
  }))
  default  = {}
  nullable = false
}

variable "sql_databases" {
  type = map(object({
    name = string

    throughput = optional(number, null)

    autoscale_settings = optional(object({
      max_throughput = number
    }), null)

    containers = optional(map(object({
      partition_key_paths    = list(string)
      name                   = string
      partition_key_version  = optional(number, 2)
      throughput             = optional(number, null)
      default_ttl            = optional(number, null)
      analytical_storage_ttl = optional(number, null)

      unique_keys = optional(list(object({
        paths = set(string)
      })), [])

      autoscale_settings = optional(object({
        max_throughput = number
      }), null)

      functions = optional(map(object({
        body = string
        name = string
      })), {})

      stored_procedures = optional(map(object({
        body = string
        name = string
      })), {})

      triggers = optional(map(object({
        body      = string
        type      = string
        operation = string
        name      = string
      })), {})

      conflict_resolution_policy = optional(object({
        mode                          = string
        conflict_resolution_path      = optional(string, null)
        conflict_resolution_procedure = optional(string, null)
      }), null)

      indexing_policy = optional(object({
        indexing_mode = string

        included_paths = optional(set(object({
          path = string
        })), [])

        excluded_paths = optional(set(object({
          path = string
        })), [])

        composite_indexes = optional(set(object({
          indexes = set(object({
            path  = string
            order = string
          }))
        })), [])

        spatial_indexes = optional(set(object({
          path = string
        })), [])
      }), null)

    })), {})
  }))
  default  = {}
  nullable = false
}

variable "sql_dedicated_gateway" {
  type = object({
    instance_size  = string
    instance_count = optional(number, 1)
  })
  default = null
}

variable "tags" {
  type    = map(string)
  default = null
}

variable "enable_telemetry" {
  type     = bool
  default  = true
  nullable = false
}

variable "location" {
  type     = string
  nullable = false
}

variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "resource_group_name" {
  type     = string
  nullable = false
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
