variable "parent_id" {
  type = string
}

variable "authentication_certificates" {
  type = list(object({
    data       = optional(string)
    name       = optional(string)
    properties = optional(object({}))
  }))
  default = null
}

variable "autoscale_configuration" {
  type = object({
    max_capacity = optional(number)
    min_capacity = number
  })
  default = null
}

variable "backend_address_pools" {
  type = list(object({
    backend_addresses = optional(list(object({
      fqdn       = optional(string)
      ip_address = optional(string)
    })))
    name       = optional(string)
    properties = optional(object({}))
  }))
  default = null
}

variable "backend_http_settings_collection" {
  type = list(object({
    affinity_cookie_name = optional(string)
    authentication_certificates = optional(list(object({
      id                             = optional(string)
      authentication_certificate_key = optional(string)
    })))
    connection_draining = optional(object({
      drain_timeout_in_sec = number
      enabled              = bool
    }))
    cookie_based_affinity               = optional(string)
    dedicated_backend_connection        = optional(bool)
    host_name                           = optional(string)
    name                                = optional(string)
    path                                = optional(string)
    pick_host_name_from_backend_address = optional(bool)
    port                                = optional(number)
    probe = optional(object({
      id        = optional(string)
      probe_key = optional(string)
    }))
    probe_enabled   = optional(bool)
    properties      = optional(object({}))
    protocol        = optional(string)
    request_timeout = optional(number)
    sni_name        = optional(string)
    trusted_root_certificates = optional(list(object({
      id                           = optional(string)
      trusted_root_certificate_key = optional(string)
    })))
    validate_cert_chain_and_expiry = optional(bool)
    validate_sni                   = optional(bool)
  }))
  default = null
}

variable "backend_settings_collection" {
  type = list(object({
    enable_l4_client_ip_preservation    = optional(bool)
    host_name                           = optional(string)
    name                                = optional(string)
    pick_host_name_from_backend_address = optional(bool)
    port                                = optional(number)
    probe = optional(object({
      id        = optional(string)
      probe_key = optional(string)
    }))
    properties = optional(object({}))
    protocol   = optional(string)
    timeout    = optional(number)
    trusted_root_certificates = optional(list(object({
      id                           = optional(string)
      trusted_root_certificate_key = optional(string)
    })))
  }))
  default = null
}

variable "custom_error_configurations" {
  type = list(object({
    custom_error_page_url = optional(string)
    status_code           = optional(string)
  }))
  default = null
}

variable "enable_fips" {
  type    = bool
  default = null
}

variable "enable_http2" {
  type    = bool
  default = null
}

variable "entra_jwt_validation_configs" {
  type = list(object({
    audiences                    = optional(list(string))
    client_id                    = optional(string)
    name                         = optional(string)
    properties                   = optional(object({}))
    tenant_id                    = optional(string)
    un_authorized_request_action = optional(string)
  }))
  default = null
}

variable "firewall_policy" {
  type = object({
    id = optional(string)
  })
  default = null
}

variable "force_firewall_policy_association" {
  type    = bool
  default = null
}

variable "frontend_ip_configurations" {
  type = list(object({
    name                         = optional(string)
    private_ip_address           = optional(string)
    private_ip_allocation_method = optional(string)
    private_link_configuration = optional(object({
      id                             = optional(string)
      private_link_configuration_key = optional(string)
    }))
    properties            = optional(object({}))
    public_ip_address     = optional(object({ id = optional(string) }))
    public_ip_address_key = optional(string)
    subnet                = optional(object({ id = optional(string) }))
  }))
  default = null
}

variable "frontend_ports" {
  type = list(object({
    name       = optional(string)
    port       = optional(number)
    properties = optional(object({}))
  }))
  default = null
}

variable "gateway_ip_configurations" {
  type = list(object({
    name       = optional(string)
    properties = optional(object({}))
    subnet     = optional(object({ id = optional(string) }))
  }))
  default = null
}

variable "global_configuration" {
  type = object({
    enable_request_buffering  = optional(bool)
    enable_response_buffering = optional(bool)
  })
  default = null
}

variable "http_listeners" {
  type = list(object({
    custom_error_configurations = optional(list(object({
      custom_error_page_url = optional(string)
      status_code           = optional(string)
    })))
    firewall_policy = optional(object({ id = optional(string) }))
    frontend_ip_configuration = optional(object({
      id                            = optional(string)
      frontend_ip_configuration_key = optional(string)
    }))
    frontend_port = optional(object({
      id                = optional(string)
      frontend_port_key = optional(string)
    }))
    host_name                      = optional(string)
    host_names                     = optional(list(string))
    name                           = optional(string)
    properties                     = optional(object({}))
    protocol                       = optional(string)
    require_server_name_indication = optional(bool)
    ssl_certificate = optional(object({
      id                  = optional(string)
      ssl_certificate_key = optional(string)
    }))
    ssl_profile = optional(object({
      id              = optional(string)
      ssl_profile_key = optional(string)
    }))
  }))
  default = null
}

variable "listeners" {
  type = list(object({
    frontend_ip_configuration = optional(object({
      id                            = optional(string)
      frontend_ip_configuration_key = optional(string)
    }))
    frontend_port = optional(object({
      id                = optional(string)
      frontend_port_key = optional(string)
    }))
    host_names = optional(list(string))
    name       = optional(string)
    properties = optional(object({}))
    protocol   = optional(string)
    ssl_certificate = optional(object({
      id                  = optional(string)
      ssl_certificate_key = optional(string)
    }))
    ssl_profile = optional(object({
      id              = optional(string)
      ssl_profile_key = optional(string)
    }))
  }))
  default = null
}

variable "load_distribution_policies" {
  type = list(object({
    load_distribution_algorithm = optional(string)
    load_distribution_targets = optional(list(object({
      backend_address_pool = optional(object({
        id                       = optional(string)
        backend_address_pool_key = optional(string)
      }))
      id                = optional(string)
      name              = optional(string)
      properties        = optional(object({}))
      weight_per_server = optional(number)
    })))
    name       = optional(string)
    properties = optional(object({}))
  }))
  default = null
}

variable "private_link_configurations" {
  type = list(object({
    ip_configurations = optional(list(object({
      id                           = optional(string)
      name                         = optional(string)
      primary                      = optional(bool)
      private_ip_address           = optional(string)
      private_ip_allocation_method = optional(string)
      properties                   = optional(object({}))
      subnet                       = optional(object({ id = optional(string) }))
    })))
    name       = optional(string)
    properties = optional(object({}))
  }))
  default = null
}

variable "probes" {
  type = list(object({
    enable_probe_proxy_protocol_header = optional(bool)
    host                               = optional(string)
    id                                 = optional(string)
    interval                           = optional(number)
    match = optional(object({
      body         = optional(string)
      status_codes = optional(list(string))
    }))
    min_servers                               = optional(number)
    name                                      = optional(string)
    path                                      = optional(string)
    pick_host_name_from_backend_http_settings = optional(bool)
    pick_host_name_from_backend_settings      = optional(bool)
    port                                      = optional(number)
    properties                                = optional(object({}))
    protocol                                  = optional(string)
    timeout                                   = optional(number)
    unhealthy_threshold                       = optional(number)
  }))
  default = null
}

variable "redirect_configurations" {
  type = list(object({
    include_path         = optional(bool)
    include_query_string = optional(bool)
    name                 = optional(string)
    path_rules = optional(list(object({
      id               = optional(string)
      path_rule_key    = optional(string)
      url_path_map_key = optional(string)
    })))
    properties    = optional(object({}))
    redirect_type = optional(string)
    request_routing_rules = optional(list(object({
      id                       = optional(string)
      request_routing_rule_key = optional(string)
    })))
    target_listener = optional(object({
      id                = optional(string)
      http_listener_key = optional(string)
    }))
    target_url = optional(string)
    url_path_maps = optional(list(object({
      id               = optional(string)
      url_path_map_key = optional(string)
    })))
  }))
  default = null
}

variable "request_routing_rules" {
  type = list(object({
    backend_address_pool = optional(object({
      id                       = optional(string)
      backend_address_pool_key = optional(string)
    }))
    backend_http_settings = optional(object({
      id                        = optional(string)
      backend_http_settings_key = optional(string)
    }))
    entra_jwt_validation_config = optional(object({
      id                              = optional(string)
      entra_jwt_validation_config_key = optional(string)
    }))
    http_listener = optional(object({
      id                = optional(string)
      http_listener_key = optional(string)
    }))
    load_distribution_policy = optional(object({
      id                           = optional(string)
      load_distribution_policy_key = optional(string)
    }))
    name       = optional(string)
    priority   = optional(number)
    properties = optional(object({}))
    redirect_configuration = optional(object({
      id                         = optional(string)
      redirect_configuration_key = optional(string)
    }))
    rewrite_rule_set = optional(object({
      id                   = optional(string)
      rewrite_rule_set_key = optional(string)
    }))
    rule_type = optional(string)
    url_path_map = optional(object({
      id               = optional(string)
      url_path_map_key = optional(string)
    }))
  }))
  default = null
}

variable "rewrite_rule_sets" {
  type = list(object({
    id         = optional(string)
    name       = optional(string)
    properties = optional(object({}))
    rewrite_rules = optional(list(object({
      action_set = optional(object({
        request_header_configurations = optional(list(object({
          header_name  = optional(string)
          header_value = optional(string)
          header_value_matcher = optional(object({
            ignore_case = optional(bool)
            negate      = optional(bool)
            pattern     = optional(string)
          }))
        })))
        response_header_configurations = optional(list(object({
          header_name  = optional(string)
          header_value = optional(string)
          header_value_matcher = optional(object({
            ignore_case = optional(bool)
            negate      = optional(bool)
            pattern     = optional(string)
          }))
        })))
        url_configuration = optional(object({
          modified_path         = optional(string)
          modified_query_string = optional(string)
          reroute               = optional(bool)
        }))
      }))
      conditions = optional(list(object({
        ignore_case = optional(bool)
        negate      = optional(bool)
        pattern     = optional(string)
        variable    = optional(string)
      })))
      name          = optional(string)
      rule_sequence = optional(number)
    })))
  }))
  default = null
}

variable "routing_rules" {
  type = list(object({
    backend_address_pool = optional(object({
      id                       = optional(string)
      backend_address_pool_key = optional(string)
    }))
    backend_settings = optional(object({
      id                   = optional(string)
      backend_settings_key = optional(string)
    }))
    listener = optional(object({
      id           = optional(string)
      listener_key = optional(string)
    }))
    name       = optional(string)
    priority   = optional(number)
    properties = optional(object({}))
    rule_type  = optional(string)
  }))
  default = null
}

variable "sku" {
  type = object({
    capacity = optional(number)
    family   = optional(string)
    name     = optional(string)
    tier     = optional(string)
  })
  default = null
}

variable "ssl_certificates" {
  type = list(object({
    data                = optional(string)
    key_vault_secret_id = optional(string)
    name                = optional(string)
    password            = optional(string)
    properties          = optional(object({}))
  }))
  default = null
}

variable "ssl_policy" {
  type = object({
    cipher_suites          = optional(list(string))
    disabled_ssl_protocols = optional(list(string))
    min_protocol_version   = optional(string)
    policy_name            = optional(string)
    policy_type            = optional(string)
  })
  default = null
}

variable "ssl_profiles" {
  type = list(object({
    client_auth_configuration = optional(object({
      verify_client_auth_mode      = optional(string)
      verify_client_cert_issuer_dn = optional(bool)
      verify_client_revocation     = optional(string)
    }))
    name       = optional(string)
    properties = optional(object({}))
    ssl_policy = optional(object({
      cipher_suites          = optional(list(string))
      disabled_ssl_protocols = optional(list(string))
      min_protocol_version   = optional(string)
      policy_name            = optional(string)
      policy_type            = optional(string)
    }))
    trusted_client_certificates = optional(list(object({
      id                             = optional(string)
      trusted_client_certificate_key = optional(string)
    })))
  }))
  default = null
}

variable "trusted_client_certificates" {
  type = list(object({
    data       = optional(string)
    name       = optional(string)
    properties = optional(object({}))
  }))
  default = null
}

variable "trusted_root_certificates" {
  type = list(object({
    data                = optional(string)
    key_vault_secret_id = optional(string)
    name                = optional(string)
    properties          = optional(object({}))
  }))
  default = null
}

variable "url_path_maps" {
  type = list(object({
    default_backend_address_pool = optional(object({
      id                       = optional(string)
      backend_address_pool_key = optional(string)
    }))
    default_backend_http_settings = optional(object({
      id                        = optional(string)
      backend_http_settings_key = optional(string)
    }))
    default_load_distribution_policy = optional(object({
      id                           = optional(string)
      load_distribution_policy_key = optional(string)
    }))
    default_redirect_configuration = optional(object({
      id                         = optional(string)
      redirect_configuration_key = optional(string)
    }))
    default_rewrite_rule_set = optional(object({
      id                   = optional(string)
      rewrite_rule_set_key = optional(string)
    }))
    name = optional(string)
    path_rules = optional(list(object({
      backend_address_pool = optional(object({
        id                       = optional(string)
        backend_address_pool_key = optional(string)
      }))
      backend_http_settings = optional(object({
        id                        = optional(string)
        backend_http_settings_key = optional(string)
      }))
      firewall_policy = optional(object({ id = optional(string) }))
      id              = optional(string)
      load_distribution_policy = optional(object({
        id                           = optional(string)
        load_distribution_policy_key = optional(string)
      }))
      name       = optional(string)
      paths      = optional(list(string))
      properties = optional(object({}))
      redirect_configuration = optional(object({
        id                         = optional(string)
        redirect_configuration_key = optional(string)
      }))
      rewrite_rule_set = optional(object({
        id                   = optional(string)
        rewrite_rule_set_key = optional(string)
      }))
    })))
    properties = optional(object({}))
  }))
  default = null
}

variable "web_application_firewall_configuration" {
  type = object({
    disabled_rule_groups = optional(list(object({
      rule_group_name = string
      rules           = optional(list(number))
    })))
    enabled = bool
    exclusions = optional(list(object({
      match_variable          = string
      selector                = string
      selector_match_operator = string
    })))
    file_upload_limit_in_mb     = optional(number)
    firewall_mode               = string
    max_request_body_size       = optional(number)
    max_request_body_size_in_kb = optional(number)
    request_body_check          = optional(bool)
    rule_set_type               = string
    rule_set_version            = string
  })
  default = null
}

variable "zones" {
  type    = list(string)
  default = null
}

variable "ignore_body_changes" {
  type = object({
    network_application_gateways = optional(list(string), [])
    network_public_ip_addresses  = optional(list(string), [])
  })
  default  = {}
  nullable = false
}

variable "resource_types" {
  type = object({
    network_application_gateways = optional(string, "Microsoft.Network/applicationGateways@2025-03-01")
    network_public_ip_addresses  = optional(string, "Microsoft.Network/publicIPAddresses@2025-03-01")
  })
  default  = {}
  nullable = false
}

variable "retry" {
  type = object({
    error_message_regex  = optional(list(string))
    interval_seconds     = optional(number)
    max_interval_seconds = optional(number)
  })
  default = null
}

variable "timeouts" {
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}

variable "public_ip_addresses" {
  type = map(object({
    name                             = string
    ddos_protection_mode             = optional(string, "VirtualNetworkInherited")
    ddos_protection_plan_resource_id = optional(string)
    domain_name_label                = optional(string)
    idle_timeout_in_minutes          = optional(number, 4)
    ip_tags                          = optional(map(string), {})
    ip_version                       = optional(string, "IPv4")
    parent_id                        = optional(string)
    public_ip_prefix_resource_id     = optional(string)
    reverse_fqdn                     = optional(string)
    tags                             = optional(map(string), {})
    zones                            = optional(list(string))
  }))
  default  = {}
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

variable "customer_managed_key" {
  type = object({
    key_vault_resource_id = string
    key_name              = string
    key_version           = optional(string, null)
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

variable "enable_telemetry" {
  type     = bool
  default  = true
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

variable "private_endpoints" {
  type = map(object({
    name = optional(string, null)
    role_assignments = optional(map(object({
      name                                   = optional(string, null)
      role_definition_id_or_name             = string
      principal_id                           = string
      description                            = optional(string, null)
      skip_service_principal_aad_check       = optional(bool, false)
      condition                              = optional(string, null)
      condition_version                      = optional(string, null)
      delegated_managed_identity_resource_id = optional(string, null)
      principal_type                         = optional(string, null)
    })), {})
    lock = optional(object({
      kind  = string
      name  = optional(string, null)
      notes = optional(string, null)
    }), null)
    tags                                    = optional(map(string), null)
    subnet_resource_id                      = string
    subresource_name                        = optional(string, null)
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
      member_name        = optional(string)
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
    condition                              = optional(string, null)
    condition_version                      = optional(string, null)
    delegated_managed_identity_resource_id = optional(string, null)
    principal_type                         = optional(string, null)
  }))
  default  = {}
  nullable = false
}

variable "tags" {
  type    = map(string)
  default = null
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
