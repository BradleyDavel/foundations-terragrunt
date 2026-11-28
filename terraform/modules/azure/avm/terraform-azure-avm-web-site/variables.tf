variable "location" {
  type     = string
  nullable = false
}

variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "parent_id" {
  type     = string
  nullable = false
}

variable "service_plan_resource_id" {
  type     = string
  nullable = false
}

variable "all_child_resources_inherit_tags" {
  type    = bool
  default = true
}

variable "always_ready" {
  type = map(object({
    name           = optional(string)
    instance_count = optional(number, 0)
  }))
  default  = {}
  nullable = false
}

variable "app_service_active_slot" {
  type = object({
    slot_key                 = optional(string)
    overwrite_network_config = optional(bool, true)
  })
  default = null
}

variable "app_settings" {
  type    = map(string)
  default = {}
}

variable "application_insights_connection_string" {
  type      = string
  default   = null
  sensitive = true
}

variable "application_insights_key" {
  type      = string
  default   = null
  sensitive = true
}

variable "auth_settings" {
  type = object({
    additional_login_parameters    = optional(map(string))
    allowed_external_redirect_urls = optional(list(string))
    default_provider               = optional(string)
    enabled                        = optional(bool, false)
    issuer                         = optional(string)
    runtime_version                = optional(string)
    token_refresh_extension_hours  = optional(number, 72)
    token_store_enabled            = optional(bool, false)
    unauthenticated_client_action  = optional(string)
    active_directory = optional(object({
      client_id                  = optional(string)
      allowed_audiences          = optional(list(string))
      client_secret              = optional(string)
      client_secret_setting_name = optional(string)
    }))
    facebook = optional(object({
      app_id                  = optional(string)
      app_secret              = optional(string)
      app_secret_setting_name = optional(string)
      oauth_scopes            = optional(list(string))
    }))
    github = optional(object({
      client_id                  = optional(string)
      client_secret              = optional(string)
      client_secret_setting_name = optional(string)
      oauth_scopes               = optional(list(string))
    }))
    google = optional(object({
      client_id                  = optional(string)
      client_secret              = optional(string)
      client_secret_setting_name = optional(string)
      oauth_scopes               = optional(list(string))
    }))
    microsoft = optional(object({
      client_id                  = optional(string)
      client_secret              = optional(string)
      client_secret_setting_name = optional(string)
      oauth_scopes               = optional(list(string))
    }))
    twitter = optional(object({
      consumer_key                 = optional(string)
      consumer_secret              = optional(string)
      consumer_secret_setting_name = optional(string)
    }))
  })
  default = null
}

variable "auth_settings_v2" {
  type = object({
    auth_enabled                           = optional(bool, false)
    config_file_path                       = optional(string)
    excluded_paths                         = optional(list(string))
    forward_proxy_convention               = optional(string, "NoProxy")
    forward_proxy_custom_host_header_name  = optional(string)
    forward_proxy_custom_proto_header_name = optional(string)
    http_route_api_prefix                  = optional(string, "/.auth")
    redirect_to_provider                   = optional(string)
    require_authentication                 = optional(bool, false)
    require_https                          = optional(bool, true)
    runtime_version                        = optional(string, "~1")
    unauthenticated_client_action          = optional(string, "RedirectToLoginPage")
    identity_providers = optional(object({
      apple = optional(object({
        enabled = optional(bool)
        login = optional(object({
          scopes = optional(list(string))
        }))
        registration = optional(object({
          client_id                  = optional(string)
          client_secret_setting_name = optional(string)
        }))
      }))
      azure_active_directory = optional(object({
        enabled             = optional(bool)
        is_auto_provisioned = optional(bool)
        login = optional(object({
          disable_www_authenticate = optional(bool)
          login_parameters         = optional(list(string))
        }))
        registration = optional(object({
          client_id                                          = optional(string)
          client_secret_certificate_issuer                   = optional(string)
          client_secret_certificate_subject_alternative_name = optional(string)
          client_secret_certificate_thumbprint               = optional(string)
          client_secret_setting_name                         = optional(string)
          open_id_issuer                                     = optional(string)
        }))
        validation = optional(object({
          allowed_audiences = optional(list(string))
          default_authorization_policy = optional(object({
            allowed_applications = optional(list(string))
            allowed_principals = optional(object({
              groups     = optional(list(string))
              identities = optional(list(string))
            }))
          }))
          jwt_claim_checks = optional(object({
            allowed_client_applications = optional(list(string))
            allowed_groups              = optional(list(string))
          }))
        }))
      }))
      azure_static_web_apps = optional(object({
        enabled = optional(bool)
        registration = optional(object({
          client_id = optional(string)
        }))
      }))
      custom_open_id_connect_providers = optional(map(object({
        enabled = optional(bool)
        login = optional(object({
          name_claim_type = optional(string)
          scopes          = optional(list(string))
        }))
        registration = optional(object({
          client_id = optional(string)
          client_credential = optional(object({
            method                     = optional(string)
            client_secret_setting_name = optional(string)
          }))
          open_id_connect_configuration = optional(object({
            authorization_endpoint           = optional(string)
            certification_uri                = optional(string)
            issuer                           = optional(string)
            token_endpoint                   = optional(string)
            well_known_open_id_configuration = optional(string)
          }))
        }))
      })))
      facebook = optional(object({
        enabled           = optional(bool)
        graph_api_version = optional(string)
        login = optional(object({
          scopes = optional(list(string))
        }))
        registration = optional(object({
          app_id                  = optional(string)
          app_secret_setting_name = optional(string)
        }))
      }))
      github = optional(object({
        enabled = optional(bool)
        login = optional(object({
          scopes = optional(list(string))
        }))
        registration = optional(object({
          client_id                  = optional(string)
          client_secret_setting_name = optional(string)
        }))
      }))
      google = optional(object({
        enabled = optional(bool)
        login = optional(object({
          scopes = optional(list(string))
        }))
        registration = optional(object({
          client_id                  = optional(string)
          client_secret_setting_name = optional(string)
        }))
        validation = optional(object({
          allowed_audiences = optional(list(string))
        }))
      }))
      legacy_microsoft_account = optional(object({
        enabled = optional(bool)
        login = optional(object({
          scopes = optional(list(string))
        }))
        registration = optional(object({
          client_id                  = optional(string)
          client_secret_setting_name = optional(string)
        }))
        validation = optional(object({
          allowed_audiences = optional(list(string))
        }))
      }))
      twitter = optional(object({
        enabled = optional(bool)
        registration = optional(object({
          consumer_key                 = optional(string)
          consumer_secret_setting_name = optional(string)
        }))
      }))
    }))
    login = optional(object({
      allowed_external_redirect_urls = optional(list(string))
      cookie_expiration = optional(object({
        convention         = optional(string, "FixedTime")
        time_to_expiration = optional(string, "08:00:00")
      }))
      nonce = optional(object({
        nonce_expiration_interval = optional(string, "00:05:00")
        validate_nonce            = optional(bool, true)
      }))
      preserve_url_fragments_for_logins = optional(bool, false)
      routes = optional(object({
        logout_endpoint = optional(string)
      }))
      token_store = optional(object({
        azure_blob_storage = optional(object({
          sas_url_setting_name = optional(string)
        }))
        enabled = optional(bool, false)
        file_system = optional(object({
          directory = optional(string)
        }))
        token_refresh_extension_hours = optional(number, 72)
      }))
    }))
  })
  default = null
}

variable "auto_generated_domain_name_label_scope" {
  type    = string
  default = null
}

variable "backup" {
  type = map(object({
    enabled             = optional(bool, true)
    name                = optional(string)
    storage_account_url = optional(string)
    schedule = optional(map(object({
      frequency_interval       = optional(number)
      frequency_unit           = optional(string)
      keep_at_least_one_backup = optional(bool)
      retention_period_days    = optional(number)
      start_time               = optional(string)
    })))
  }))
  default  = {}
  nullable = false
}

variable "builtin_logging_enabled" {
  type    = bool
  default = true
}

variable "bundle_version" {
  type    = string
  default = "[1.*, 2.0.0)"
}

variable "certificates" {
  type = map(object({
    name                  = optional(string)
    key_vault_id          = optional(string)
    key_vault_secret_name = optional(string)
    pfx_blob              = optional(string)
    password              = optional(string)
    host_names            = optional(list(string))
    tags                  = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "client_affinity_enabled" {
  type    = bool
  default = false
}

variable "client_affinity_partitioning_enabled" {
  type    = bool
  default = null
}

variable "client_affinity_proxy_enabled" {
  type    = bool
  default = null
}

variable "client_certificate_enabled" {
  type    = bool
  default = false
}

variable "client_certificate_exclusion_paths" {
  type    = string
  default = null
}

variable "client_certificate_mode" {
  type    = string
  default = "Required"
}

variable "connection_strings" {
  type = map(object({
    name  = optional(string)
    type  = optional(string)
    value = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "container_size" {
  type    = number
  default = null
}

variable "content_share_force_disabled" {
  type    = bool
  default = false
}

variable "custom_domains" {
  type = map(object({
    hostname        = string
    ssl_state       = optional(string)
    thumbprint      = optional(string)
    certificate_key = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "daily_memory_time_quota" {
  type    = number
  default = 0
}

variable "dapr_config" {
  type = object({
    app_id                = optional(string)
    app_port              = optional(number)
    enable_api_logging    = optional(bool)
    enabled               = optional(bool)
    http_max_request_size = optional(number)
    http_read_buffer_size = optional(number)
    log_level             = optional(string)
  })
  default = null
}

variable "delete_empty_service_plan" {
  type     = bool
  default  = true
  nullable = false
}

variable "deployment_slots" {
  type = map(object({
    name                                   = optional(string)
    auto_generated_domain_name_label_scope = optional(string)
    client_affinity_enabled                = optional(bool, false)
    client_affinity_partitioning_enabled   = optional(bool)
    client_affinity_proxy_enabled          = optional(bool)
    client_certificate_enabled             = optional(bool, false)
    client_certificate_exclusion_paths     = optional(string, null)
    client_certificate_mode                = optional(string, "Required")
    container_size                         = optional(number)
    dapr_config = optional(object({
      app_id                = optional(string)
      app_port              = optional(number)
      enable_api_logging    = optional(bool)
      enabled               = optional(bool)
      http_max_request_size = optional(number)
      http_read_buffer_size = optional(number)
      log_level             = optional(string)
    }))
    dns_configuration = optional(object({
      dns_alt_server            = optional(string)
      dns_max_cache_timeout     = optional(number)
      dns_retry_attempt_count   = optional(number)
      dns_retry_attempt_timeout = optional(number)
      dns_servers               = optional(list(string))
    }))
    enabled                                  = optional(bool, true)
    end_to_end_encryption_enabled            = optional(bool)
    ftp_publish_basic_authentication_enabled = optional(bool, false)
    hosting_environment_id                   = optional(string)
    host_names_disabled                      = optional(bool)
    https_only                               = optional(bool, true)
    hyper_v                                  = optional(bool)
    ip_mode                                  = optional(string)
    key_vault_reference_identity             = optional(string, null)
    managed_environment_id                   = optional(string)
    managed_identities = optional(object({
      system_assigned            = optional(bool, false)
      user_assigned_resource_ids = optional(set(string), [])
    }), {})
    public_network_access_enabled = optional(bool, false)
    redundancy_mode               = optional(string)
    resource_config = optional(object({
      cpu    = optional(number)
      memory = optional(string)
    }))
    scm_site_also_stopped                          = optional(bool)
    server_farm_id                                 = optional(string, null)
    ssh_enabled                                    = optional(bool)
    storage_account_required                       = optional(bool)
    tags                                           = optional(map(string))
    virtual_network_subnet_id                      = optional(string, null)
    vnet_route_all_traffic                         = optional(bool, false)
    vnet_application_traffic_enabled               = optional(bool, false)
    vnet_backup_restore_enabled                    = optional(bool, false)
    vnet_content_share_enabled                     = optional(bool, false)
    vnet_image_pull_enabled                        = optional(bool, false)
    webdeploy_publish_basic_authentication_enabled = optional(bool, false)
    workload_profile_name                          = optional(string)
    app_settings                                   = optional(map(string), {})
    site_config = optional(object({
      always_on             = optional(bool, true)
      api_definition_url    = optional(string)
      api_management_api_id = optional(string)
      app_command_line      = optional(string)
      app_scale_limit       = optional(number)
      auto_heal_enabled     = optional(bool)
      auto_heal_rules = optional(object({
        actions = optional(object({
          action_type = string
          custom_action = optional(object({
            exe        = string
            parameters = optional(string)
          }))
          min_process_execution_time = optional(string, "00:00:00")
        }))
        triggers = optional(object({
          private_bytes_in_kb = optional(number)
          requests = optional(object({
            count         = number
            time_interval = string
          }))
          slow_requests = optional(object({
            count         = number
            time_interval = string
            time_taken    = string
            path          = optional(string)
          }))
          slow_requests_with_path = optional(list(object({
            count         = number
            time_interval = string
            time_taken    = string
            path          = optional(string)
          })), [])
          status_codes = optional(list(object({
            count         = number
            time_interval = string
            status        = number
            path          = optional(string)
            sub_status    = optional(number)
            win32_status  = optional(number)
          })), [])
          status_codes_range = optional(list(object({
            count         = number
            time_interval = string
            status_codes  = string
            path          = optional(string)
          })), [])
        }))
      }))
      auto_swap_slot_name                           = optional(string)
      container_registry_managed_identity_client_id = optional(string)
      container_registry_use_managed_identity       = optional(bool)
      cors = optional(object({
        allowed_origins     = optional(list(string))
        support_credentials = optional(bool, false)
      }))
      default_documents              = optional(list(string))
      detailed_error_logging_enabled = optional(bool)
      document_root                  = optional(string)
      dotnet_framework_version       = optional(string)
      elastic_instance_minimum       = optional(number)
      elastic_web_app_scale_limit    = optional(number)
      experiments = optional(object({
        ramp_up_rules = optional(list(object({
          action_host_name             = optional(string)
          change_decision_callback_url = optional(string)
          change_interval_in_minutes   = optional(number)
          change_step                  = optional(number)
          max_reroute_percentage       = optional(number)
          min_reroute_percentage       = optional(number)
          name                         = optional(string)
          reroute_percentage           = optional(number)
        })), [])
      }))
      ftps_state = optional(string, "FtpsOnly")
      handler_mappings = optional(list(object({
        arguments        = optional(string)
        extension        = optional(string)
        script_processor = optional(string)
      })))
      health_check_path    = optional(string)
      http2_enabled        = optional(bool, false)
      http20_proxy_flag    = optional(number)
      http_logging_enabled = optional(bool)
      ip_restriction = optional(list(object({
        action                    = optional(string, "Allow")
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number, 65000)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
        headers = optional(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        }))
      })), [])
      ip_restriction_default_action = optional(string, "Allow")
      java_container                = optional(string)
      java_container_version        = optional(string)
      java_version                  = optional(string)
      limits = optional(object({
        max_disk_size_in_mb = optional(number)
        max_memory_in_mb    = optional(number)
        max_percentage_cpu  = optional(number)
      }))
      linux_fx_version          = optional(string)
      load_balancing_mode       = optional(string, "LeastRequests")
      local_mysql_enabled       = optional(bool, false)
      logs_directory_size_limit = optional(number)
      managed_pipeline_mode     = optional(string, "Integrated")
      metadata = optional(list(object({
        name  = string
        value = string
      })))
      min_tls_cipher_suite             = optional(string)
      minimum_tls_version              = optional(string, "1.3")
      node_version                     = optional(string)
      php_version                      = optional(string)
      powershell_version               = optional(string)
      pre_warmed_instance_count        = optional(number)
      python_version                   = optional(string)
      remote_debugging_enabled         = optional(bool, false)
      remote_debugging_version         = optional(string)
      request_tracing_enabled          = optional(bool)
      request_tracing_expiration_time  = optional(string)
      runtime_scale_monitoring_enabled = optional(bool)
      scm_ip_restriction = optional(list(object({
        action                    = optional(string, "Allow")
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number, 65000)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
        headers = optional(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        }))
      })), [])
      scm_ip_restriction_default_action      = optional(string, "Allow")
      scm_minimum_tls_version                = optional(string, "1.2")
      scm_type                               = optional(string, "None")
      scm_use_main_ip_restriction            = optional(bool, false)
      tracing_options                        = optional(string)
      use_32_bit_worker                      = optional(bool, false)
      vnet_private_ports_count               = optional(number)
      vnet_route_all_enabled                 = optional(bool, false)
      website_time_zone                      = optional(string)
      websockets_enabled                     = optional(bool, false)
      windows_fx_version                     = optional(string)
      worker_count                           = optional(number)
      application_insights_connection_string = optional(string)
      application_insights_key               = optional(string)
      application_stack = optional(object({
        docker = optional(object({
          docker_image_name   = optional(string)
          docker_registry_url = optional(string)
          docker_image_tag    = optional(string, "latest")
        }))
        dotnet = optional(object({
          dotnet_version              = optional(string)
          current_stack               = optional(string)
          use_custom_runtime          = optional(bool, false)
          use_dotnet_isolated_runtime = optional(bool, false)
        }))
        java = optional(object({
          java_version           = optional(string)
          java_container         = optional(string)
          java_container_version = optional(string)
        }))
        node = optional(object({
          node_version = optional(string)
        }))
        php = optional(object({
          php_version = optional(string)
        }))
        python = optional(object({
          python_version = optional(string)
        }))
        powershell = optional(object({
          powershell_version = optional(string)
        }))
      }))
      virtual_application = optional(list(object({
        physical_path   = optional(string, "site\\wwwroot")
        preload_enabled = optional(bool, false)
        virtual_path    = optional(string, "/")
        virtual_directory = optional(list(object({
          physical_path = optional(string)
          virtual_path  = optional(string)
        })), [])
      })), [])
    }), {})
    lock = optional(object({
      kind = string
      name = optional(string, null)
    }), null)
    private_endpoints = optional(map(object({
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
        member_name        = optional(string, null)
      })), {})
    })), {})
    role_assignments = optional(map(object({
      role_definition_id_or_name             = string
      principal_id                           = string
      description                            = optional(string, null)
      skip_service_principal_aad_check       = optional(bool, false)
      condition                              = optional(string, null)
      condition_version                      = optional(string, null)
      delegated_managed_identity_resource_id = optional(string, null)
      principal_type                         = optional(string, null)
    })), {})
    storage_shares_to_mount = optional(map(object({
      account_name = string
      mount_path   = string
      name         = string
      share_name   = string
      type         = optional(string, "AzureFiles")
    })), {})
    connection_strings = optional(map(object({
      name  = optional(string)
      type  = optional(string)
      value = optional(string)
    })), {})
    manage_connection_strings = optional(bool, true)
    zip_deploy_file           = optional(string)
    zip_deploy_wait_duration  = optional(string, "60s")
    custom_domains = optional(map(object({
      hostname        = string
      ssl_state       = optional(string)
      thumbprint      = optional(string)
      certificate_key = optional(string)
    })), {})
  }))
  default  = {}
  nullable = false
}

variable "deployment_slots_inherit_lock" {
  type    = bool
  default = true
}

variable "diagnostic_settings" {
  type = map(object({
    name = optional(string, null)
    logs = optional(set(object({
      category       = optional(string, null)
      category_group = optional(string, null)
      enabled        = optional(bool, true)
      retention_policy = optional(object({
        days    = optional(number, 0)
        enabled = optional(bool, false)
      }), {})
    })), [])
    metrics = optional(set(object({
      category = optional(string, null)
      enabled  = optional(bool, true)
      retention_policy = optional(object({
        days    = optional(number, 0)
        enabled = optional(bool, false)
      }), {})
    })), [])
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

variable "dns_configuration" {
  type = object({
    dns_alt_server            = optional(string)
    dns_max_cache_timeout     = optional(number)
    dns_retry_attempt_count   = optional(number)
    dns_retry_attempt_timeout = optional(number)
    dns_servers               = optional(list(string))
  })
  default = null
}

variable "enable_telemetry" {
  type     = bool
  default  = true
  nullable = false
}

variable "enabled" {
  type    = bool
  default = true
}

variable "end_to_end_encryption_enabled" {
  type    = bool
  default = null
}

variable "fc1_runtime_name" {
  type    = string
  default = null
}

variable "fc1_runtime_version" {
  type    = string
  default = null
}

variable "ftp_publish_basic_authentication_enabled" {
  type    = bool
  default = false
}

variable "function_app_uses_fc1" {
  type     = bool
  default  = false
  nullable = false
}

variable "functions_extension_version" {
  type    = string
  default = "~4"
}

variable "host_names_disabled" {
  type    = bool
  default = null
}

variable "hosting_environment_id" {
  type    = string
  default = null
}

variable "https_only" {
  type    = bool
  default = true
}

variable "hyper_v" {
  type    = bool
  default = null
}

variable "ignore_body_changes" {
  type = object({
    authorization_locks                               = optional(list(string), [])
    authorization_role_assignments                    = optional(list(string), [])
    insights_diagnostic_settings                      = optional(list(string), [])
    network_private_endpoints                         = optional(list(string), [])
    network_private_endpoints_private_dns_zone_groups = optional(list(string), [])
    web_sites                                         = optional(list(string), [])

    certificate = optional(object({
      web_certificates = optional(list(string), [])
    }), {})
    config_appsettings = optional(object({
      web_sites_config       = optional(list(string), [])
      web_sites_slots_config = optional(list(string), [])
    }), {})
    config_authsettings = optional(object({
      web_sites_config = optional(list(string), [])
    }), {})
    config_authsettingsv2 = optional(object({
      web_sites_config = optional(list(string), [])
    }), {})
    config_azurestorageaccounts = optional(object({
      web_sites       = optional(list(string), [])
      web_sites_slots = optional(list(string), [])
    }), {})
    config_backup = optional(object({
      web_sites_config = optional(list(string), [])
    }), {})
    config_connectionstrings = optional(object({
      web_sites_config       = optional(list(string), [])
      web_sites_slots_config = optional(list(string), [])
    }), {})
    config_logs = optional(object({
      web_sites_config = optional(list(string), [])
    }), {})
    config_metadata = optional(object({
      web_sites_config       = optional(list(string), [])
      web_sites_slots_config = optional(list(string), [])
    }), {})
    config_slotconfignames = optional(object({
      web_sites_config = optional(list(string), [])
    }), {})
    extensions_zipdeploy = optional(object({
      web_sites       = optional(list(string), [])
      web_sites_slots = optional(list(string), [])
    }), {})
    hostname_binding = optional(object({
      web_sites_host_name_bindings       = optional(list(string), [])
      web_sites_slots_host_name_bindings = optional(list(string), [])
    }), {})
    publishing_credential_policy = optional(object({
      web_sites_basic_publishing_credentials_policies       = optional(list(string), [])
      web_sites_slots_basic_publishing_credentials_policies = optional(list(string), [])
    }), {})
    slot = optional(object({
      authorization_locks                               = optional(list(string), [])
      authorization_role_assignments                    = optional(list(string), [])
      network_private_endpoints                         = optional(list(string), [])
      network_private_endpoints_private_dns_zone_groups = optional(list(string), [])
      web_sites_slots                                   = optional(list(string), [])

      config_appsettings = optional(object({
        web_sites_config       = optional(list(string), [])
        web_sites_slots_config = optional(list(string), [])
      }), {})
      config_azurestorageaccounts = optional(object({
        web_sites       = optional(list(string), [])
        web_sites_slots = optional(list(string), [])
      }), {})
      config_connectionstrings = optional(object({
        web_sites_config       = optional(list(string), [])
        web_sites_slots_config = optional(list(string), [])
      }), {})
      config_metadata = optional(object({
        web_sites_config       = optional(list(string), [])
        web_sites_slots_config = optional(list(string), [])
      }), {})
      extensions_zipdeploy = optional(object({
        web_sites       = optional(list(string), [])
        web_sites_slots = optional(list(string), [])
      }), {})
      publishing_credential_policy = optional(object({
        web_sites_basic_publishing_credentials_policies       = optional(list(string), [])
        web_sites_slots_basic_publishing_credentials_policies = optional(list(string), [])
      }), {})
    }), {})
  })
  default  = {}
  nullable = false
}

variable "instance_memory_in_mb" {
  type    = number
  default = 2048
}

variable "ip_mode" {
  type    = string
  default = null
}

variable "key_vault_reference_identity" {
  type    = string
  default = null
}

variable "kind" {
  type     = string
  default  = "webapp"
  nullable = false
}

variable "lock" {
  type = object({
    kind = string
    name = optional(string, null)
  })
  default = null
}

variable "logic_app_node_version" {
  type    = string
  default = "~22"
}

variable "logic_app_runtime_version" {
  type    = string
  default = "~4"
}

variable "logs" {
  type = map(object({
    application_logs = optional(map(object({
      azure_blob_storage = optional(object({
        level             = optional(string, "Off")
        retention_in_days = optional(number, 0)
        sas_url           = string
      }))
      file_system = optional(object({
        level = optional(string, "Off")
      }), {})
    })), {})
    detailed_error_messages = optional(bool, false)
    failed_requests_tracing = optional(bool, false)
    http_logs = optional(map(object({
      azure_blob_storage = optional(object({
        retention_in_days = optional(number, 0)
        sas_url           = string
      }))
      file_system = optional(object({
        retention_in_days = optional(number, 0)
        retention_in_mb   = number
      }))
    })), {})
  }))
  default  = {}
  nullable = false
}

variable "manage_connection_strings" {
  type     = bool
  default  = true
  nullable = false
}

variable "managed_environment_id" {
  type    = string
  default = null
}

variable "managed_identities" {
  type = object({
    system_assigned            = optional(bool, false)
    user_assigned_resource_ids = optional(set(string), [])
  })
  default  = {}
  nullable = false

  # `storage_uses_managed_identity` names an identity the Functions host must
  # authenticate as, but on its own it does not create one. Without these guards a
  # consumer can emit `AzureWebJobsStorage__credential = managedidentity` for an
  # app that has no identity at all, which is the #367 startup failure reached by
  # a different route. The failure surfaces at runtime, so the plan has to catch
  # it.
  #
  # Supplying `AzureWebJobsStorage__clientId` through `var.app_settings` selects
  # an identity just as well as the input does. The case-insensitive extraction
  # in `locals.app_settings.tf` validates that path before allowing it to satisfy
  # the identity requirement.
  #
  # `AzureWebJobsStorage__credential` deliberately does not count. It says *how*
  # to authenticate, not *which* identity to authenticate as, so a caller who
  # supplies it has told us no more than `storage_uses_managed_identity` already
  # did. `__clientId` is the only key that names an identity.
}

variable "maximum_instance_count" {
  type    = number
  default = null
}

variable "os_type" {
  type     = string
  default  = "Linux"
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
      member_name        = optional(string, null)
    })), {})
  }))
  default  = {}
  nullable = false
}

variable "private_endpoints_inherit_lock" {
  type    = bool
  default = true
}

variable "private_endpoints_manage_dns_zone_group" {
  type     = bool
  default  = true
  nullable = false
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

variable "redundancy_mode" {
  type    = string
  default = null
}

variable "resource_config" {
  type = object({
    cpu    = optional(number)
    memory = optional(string)
  })
  default = null
}

variable "resource_types" {
  type = object({
    authorization_locks                               = optional(string, "Microsoft.Authorization/locks@2020-05-01")
    authorization_role_assignments                    = optional(string, "Microsoft.Authorization/roleAssignments@2022-04-01")
    insights_diagnostic_settings                      = optional(string, "Microsoft.Insights/diagnosticSettings@2021-05-01-preview")
    network_private_endpoints                         = optional(string, "Microsoft.Network/privateEndpoints@2024-05-01")
    network_private_endpoints_private_dns_zone_groups = optional(string, "Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2024-05-01")
    web_sites                                         = optional(string, "Microsoft.Web/sites@2025-03-01")

    certificate = optional(object({
      web_certificates = optional(string)
    }), {})
    config_appsettings = optional(object({
      web_sites_config       = optional(string)
      web_sites_slots_config = optional(string)
    }), {})
    config_authsettings = optional(object({
      web_sites_config = optional(string)
    }), {})
    config_authsettingsv2 = optional(object({
      web_sites_config = optional(string)
    }), {})
    config_azurestorageaccounts = optional(object({
      web_sites       = optional(string)
      web_sites_slots = optional(string)
    }), {})
    config_backup = optional(object({
      web_sites_config = optional(string)
    }), {})
    config_connectionstrings = optional(object({
      web_sites_config       = optional(string)
      web_sites_slots_config = optional(string)
    }), {})
    config_logs = optional(object({
      web_sites_config = optional(string)
    }), {})
    config_metadata = optional(object({
      web_sites_config       = optional(string)
      web_sites_slots_config = optional(string)
    }), {})
    config_slotconfignames = optional(object({
      web_sites_config = optional(string)
    }), {})
    extensions_zipdeploy = optional(object({
      web_sites       = optional(string)
      web_sites_slots = optional(string)
    }), {})
    hostname_binding = optional(object({
      web_sites_host_name_bindings       = optional(string)
      web_sites_slots_host_name_bindings = optional(string)
    }), {})
    publishing_credential_policy = optional(object({
      web_sites_basic_publishing_credentials_policies       = optional(string)
      web_sites_slots_basic_publishing_credentials_policies = optional(string)
    }), {})
    slot = optional(object({
      authorization_locks                               = optional(string)
      authorization_role_assignments                    = optional(string)
      network_private_endpoints                         = optional(string)
      network_private_endpoints_private_dns_zone_groups = optional(string)
      web_sites_slots                                   = optional(string)

      config_appsettings = optional(object({
        web_sites_config       = optional(string)
        web_sites_slots_config = optional(string)
      }), {})
      config_azurestorageaccounts = optional(object({
        web_sites       = optional(string)
        web_sites_slots = optional(string)
      }), {})
      config_connectionstrings = optional(object({
        web_sites_config       = optional(string)
        web_sites_slots_config = optional(string)
      }), {})
      config_metadata = optional(object({
        web_sites_config       = optional(string)
        web_sites_slots_config = optional(string)
      }), {})
      extensions_zipdeploy = optional(object({
        web_sites       = optional(string)
        web_sites_slots = optional(string)
      }), {})
      publishing_credential_policy = optional(object({
        web_sites_basic_publishing_credentials_policies       = optional(string)
        web_sites_slots_basic_publishing_credentials_policies = optional(string)
      }), {})
    }), {})
  })
  default  = {}
  nullable = false
}

variable "retry" {
  type = object({
    error_message_regex  = optional(list(string), ["Cannot modify this site because another operation is in progress"])
    interval_seconds     = optional(number, 10)
    max_interval_seconds = optional(number)
  })
  default = {}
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

variable "scm_publish_basic_authentication_enabled" {
  type    = bool
  default = true
}

variable "scm_site_also_stopped" {
  type    = bool
  default = null
}

variable "site_config" {
  type = object({
    always_on             = optional(bool, true)
    api_definition_url    = optional(string)
    api_management_api_id = optional(string)
    app_command_line      = optional(string)
    app_scale_limit       = optional(number)
    auto_heal_enabled     = optional(bool)
    auto_heal_rules = optional(object({
      actions = optional(object({
        action_type = string
        custom_action = optional(object({
          exe        = string
          parameters = optional(string)
        }))
        min_process_execution_time = optional(string, "00:00:00")
      }))
      triggers = optional(object({
        private_bytes_in_kb = optional(number)
        requests = optional(object({
          count         = number
          time_interval = string
        }))
        slow_requests = optional(object({
          count         = number
          time_interval = string
          time_taken    = string
          path          = optional(string)
        }))
        slow_requests_with_path = optional(list(object({
          count         = number
          time_interval = string
          time_taken    = string
          path          = optional(string)
        })), [])
        status_codes = optional(list(object({
          count         = number
          time_interval = string
          status        = number
          path          = optional(string)
          sub_status    = optional(number)
          win32_status  = optional(number)
        })), [])
        status_codes_range = optional(list(object({
          count         = number
          time_interval = string
          status_codes  = string
          path          = optional(string)
        })), [])
      }))
    }))
    auto_swap_slot_name                           = optional(string)
    container_registry_managed_identity_client_id = optional(string)
    container_registry_use_managed_identity       = optional(bool)
    default_documents                             = optional(list(string))
    detailed_error_logging_enabled                = optional(bool)
    document_root                                 = optional(string)
    dotnet_framework_version                      = optional(string)
    elastic_instance_minimum                      = optional(number)
    elastic_web_app_scale_limit                   = optional(number)
    experiments = optional(object({
      ramp_up_rules = optional(list(object({
        action_host_name             = optional(string)
        change_decision_callback_url = optional(string)
        change_interval_in_minutes   = optional(number)
        change_step                  = optional(number)
        max_reroute_percentage       = optional(number)
        min_reroute_percentage       = optional(number)
        name                         = optional(string)
        reroute_percentage           = optional(number)
      })), [])
    }))
    ftps_state = optional(string, "FtpsOnly")
    handler_mappings = optional(list(object({
      arguments        = optional(string)
      extension        = optional(string)
      script_processor = optional(string)
    })))
    health_check_path             = optional(string)
    http2_enabled                 = optional(bool, false)
    http20_proxy_flag             = optional(number)
    http_logging_enabled          = optional(bool)
    ip_restriction_default_action = optional(string, "Allow")
    java_container                = optional(string)
    java_container_version        = optional(string)
    java_version                  = optional(string)
    limits = optional(object({
      max_disk_size_in_mb = optional(number)
      max_memory_in_mb    = optional(number)
      max_percentage_cpu  = optional(number)
    }))
    linux_fx_version          = optional(string)
    load_balancing_mode       = optional(string, "LeastRequests")
    local_mysql_enabled       = optional(bool, false)
    logs_directory_size_limit = optional(number)
    managed_pipeline_mode     = optional(string, "Integrated")
    metadata = optional(list(object({
      name  = string
      value = string
    })))
    min_tls_cipher_suite                   = optional(string)
    minimum_tls_version                    = optional(string, "1.3")
    node_version                           = optional(string)
    php_version                            = optional(string)
    powershell_version                     = optional(string)
    pre_warmed_instance_count              = optional(number)
    python_version                         = optional(string)
    remote_debugging_enabled               = optional(bool, false)
    remote_debugging_version               = optional(string)
    request_tracing_enabled                = optional(bool)
    request_tracing_expiration_time        = optional(string)
    runtime_scale_monitoring_enabled       = optional(bool)
    scm_ip_restriction_default_action      = optional(string, "Allow")
    scm_minimum_tls_version                = optional(string, "1.2")
    scm_type                               = optional(string, "None")
    scm_use_main_ip_restriction            = optional(bool, false)
    tracing_options                        = optional(string)
    use_32_bit_worker                      = optional(bool, false)
    vnet_private_ports_count               = optional(number)
    vnet_route_all_enabled                 = optional(bool, false)
    website_time_zone                      = optional(string)
    websockets_enabled                     = optional(bool, false)
    windows_fx_version                     = optional(string)
    worker_count                           = optional(number)
    application_insights_connection_string = optional(string)
    application_insights_key               = optional(string)
    cors = optional(object({
      allowed_origins     = optional(list(string))
      support_credentials = optional(bool, false)
    }))
    ip_restriction = optional(list(object({
      action                    = optional(string, "Allow")
      ip_address                = optional(string)
      name                      = optional(string)
      priority                  = optional(number, 65000)
      service_tag               = optional(string)
      virtual_network_subnet_id = optional(string)
      headers = optional(object({
        x_azure_fdid      = optional(list(string))
        x_fd_health_probe = optional(list(string))
        x_forwarded_for   = optional(list(string))
        x_forwarded_host  = optional(list(string))
      }))
    })), [])
    scm_ip_restriction = optional(list(object({
      action                    = optional(string, "Allow")
      ip_address                = optional(string)
      name                      = optional(string)
      priority                  = optional(number, 65000)
      service_tag               = optional(string)
      virtual_network_subnet_id = optional(string)
      headers = optional(object({
        x_azure_fdid      = optional(list(string))
        x_fd_health_probe = optional(list(string))
        x_forwarded_for   = optional(list(string))
        x_forwarded_host  = optional(list(string))
      }))
    })), [])
    application_stack = optional(object({
      docker = optional(object({
        docker_image_name   = optional(string)
        docker_registry_url = optional(string)
        docker_image_tag    = optional(string, "latest")
      }))
      dotnet = optional(object({
        dotnet_version              = optional(string)
        current_stack               = optional(string)
        use_custom_runtime          = optional(bool, false)
        use_dotnet_isolated_runtime = optional(bool, false)
      }))
      java = optional(object({
        java_version           = optional(string)
        java_container         = optional(string)
        java_container_version = optional(string)
      }))
      node = optional(object({
        node_version = optional(string)
      }))
      php = optional(object({
        php_version = optional(string)
      }))
      python = optional(object({
        python_version = optional(string)
      }))
      powershell = optional(object({
        powershell_version = optional(string)
      }))
    }))
    virtual_application = optional(list(object({
      physical_path   = optional(string, "site\\wwwroot")
      preload_enabled = optional(bool, false)
      virtual_path    = optional(string, "/")
      virtual_directory = optional(list(object({
        physical_path = optional(string)
        virtual_path  = optional(string)
      })), [])
    })), [])
  })
  default  = {}
  nullable = false
}

variable "slot_sensitive_app_settings" {
  type      = map(map(string))
  default   = {}
  nullable  = false
  sensitive = true
}

variable "slots_storage_shares_to_mount_sensitive_values" {
  type      = map(string)
  default   = {}
  nullable  = false
  sensitive = true
}

variable "ssh_enabled" {
  type    = bool
  default = null
}

variable "sticky_settings" {
  type = map(object({
    app_setting_names       = optional(list(string))
    connection_string_names = optional(list(string))
  }))
  default  = {}
  nullable = false
}

variable "storage_account_access_key" {
  type      = string
  default   = null
  sensitive = true
}

variable "storage_account_name" {
  type    = string
  default = null
}

variable "storage_account_required" {
  type    = bool
  default = null
}

variable "storage_account_share_name" {
  type    = string
  default = null
}

variable "storage_authentication_type" {
  type    = string
  default = null
}

variable "storage_container_endpoint" {
  type    = string
  default = null
}

variable "storage_container_type" {
  type     = string
  default  = "blobContainer"
  nullable = false
}

variable "storage_shares_to_mount" {
  type = map(object({
    access_key   = string
    account_name = string
    mount_path   = string
    name         = string
    share_name   = string
    type         = optional(string, "AzureFiles")
  }))
  default  = {}
  nullable = false
}

variable "storage_user_assigned_identity_client_id" {
  type    = string
  default = null
}

variable "storage_user_assigned_identity_id" {
  type    = string
  default = null
}

variable "storage_uses_managed_identity" {
  type     = bool
  default  = false
  nullable = false
}

variable "tags" {
  type    = map(string)
  default = null
}

variable "timeouts" {
  type = object({
    create = optional(string)
    delete = optional(string)
    read   = optional(string)
    update = optional(string)
  })
  default = null
}

variable "use_extension_bundle" {
  type    = bool
  default = true
}

variable "virtual_network_backup_restore_enabled" {
  type    = bool
  default = false
}

variable "virtual_network_subnet_id" {
  type    = string
  default = null
}

variable "vnet_application_traffic_enabled" {
  type    = bool
  default = false
}

variable "vnet_content_share_enabled" {
  type    = bool
  default = false
}

variable "vnet_image_pull_enabled" {
  type    = bool
  default = false
}

variable "vnet_route_all_traffic" {
  type    = bool
  default = false
}

variable "workload_profile_name" {
  type    = string
  default = null
}

variable "zip_deploy_file" {
  type    = string
  default = null
}

variable "zip_deploy_wait_duration" {
  type    = string
  default = "60s"
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
