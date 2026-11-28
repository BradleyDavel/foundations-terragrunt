# Native provider resource: https://docs.oracle.com/en-us/iaas/tools/terraform-provider-oci/9.13.0/docs/r/container_instances_container_instance.html
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "container-instance")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
}

resource "oci_container_instances_container_instance" "this" {
  count                                = module.label.enabled ? 1 : 0
  availability_domain                  = var.availability_domain
  compartment_id                       = var.compartment_id
  container_restart_policy             = var.container_restart_policy
  defined_tags                         = var.defined_tags
  display_name                         = module.label.id
  fault_domain                         = var.fault_domain
  freeform_tags                        = module.label.tags
  graceful_shutdown_timeout_in_seconds = var.graceful_shutdown_timeout_in_seconds
  shape                                = var.shape
  state                                = var.state
  dynamic "containers" {
    iterator = containers_block
    for_each = var.containers
    content {
      arguments                      = containers_block.value.arguments
      command                        = containers_block.value.command
      defined_tags                   = containers_block.value.defined_tags
      display_name                   = containers_block.value.display_name
      environment_variables          = containers_block.value.environment_variables
      freeform_tags                  = containers_block.value.freeform_tags
      image_url                      = containers_block.value.image_url
      is_resource_principal_disabled = containers_block.value.is_resource_principal_disabled
      working_directory              = containers_block.value.working_directory
      dynamic "health_checks" {
        iterator = health_checks_block
        for_each = containers_block.value.health_checks
        content {
          failure_action           = health_checks_block.value.failure_action
          failure_threshold        = health_checks_block.value.failure_threshold
          health_check_type        = health_checks_block.value.health_check_type
          initial_delay_in_seconds = health_checks_block.value.initial_delay_in_seconds
          interval_in_seconds      = health_checks_block.value.interval_in_seconds
          name                     = health_checks_block.value.name
          path                     = health_checks_block.value.path
          port                     = health_checks_block.value.port
          status                   = health_checks_block.value.status
          status_details           = health_checks_block.value.status_details
          success_threshold        = health_checks_block.value.success_threshold
          timeout_in_seconds       = health_checks_block.value.timeout_in_seconds
          dynamic "headers" {
            iterator = headers_block
            for_each = health_checks_block.value.headers
            content {
              name  = headers_block.value.name
              value = headers_block.value.value
            }
          }
        }
      }
      dynamic "resource_config" {
        iterator = resource_config_block
        for_each = containers_block.value.resource_config == null ? [] : [containers_block.value.resource_config]
        content {
          memory_limit_in_gbs = resource_config_block.value.memory_limit_in_gbs
          vcpus_limit         = resource_config_block.value.vcpus_limit
        }
      }
      dynamic "security_context" {
        iterator = security_context_block
        for_each = containers_block.value.security_context == null ? [] : [containers_block.value.security_context]
        content {
          is_non_root_user_check_enabled = security_context_block.value.is_non_root_user_check_enabled
          is_root_file_system_readonly   = security_context_block.value.is_root_file_system_readonly
          run_as_group                   = security_context_block.value.run_as_group
          run_as_user                    = security_context_block.value.run_as_user
          security_context_type          = security_context_block.value.security_context_type
          dynamic "capabilities" {
            iterator = capabilities_block
            for_each = security_context_block.value.capabilities == null ? [] : [security_context_block.value.capabilities]
            content {
              add_capabilities  = capabilities_block.value.add_capabilities
              drop_capabilities = capabilities_block.value.drop_capabilities
            }
          }
        }
      }
      dynamic "volume_mounts" {
        iterator = volume_mounts_block
        for_each = containers_block.value.volume_mounts
        content {
          is_read_only = volume_mounts_block.value.is_read_only
          mount_path   = volume_mounts_block.value.mount_path
          partition    = volume_mounts_block.value.partition
          sub_path     = volume_mounts_block.value.sub_path
          volume_name  = volume_mounts_block.value.volume_name
        }
      }
    }
  }
  dynamic "dns_config" {
    iterator = dns_config_block
    for_each = var.dns_config == null ? [] : [var.dns_config]
    content {
      nameservers = dns_config_block.value.nameservers
      options     = dns_config_block.value.options
      searches    = dns_config_block.value.searches
    }
  }
  dynamic "image_pull_secrets" {
    iterator = image_pull_secrets_block
    for_each = var.image_pull_secrets
    content {
      password          = image_pull_secrets_block.value.password
      registry_endpoint = image_pull_secrets_block.value.registry_endpoint
      secret_id         = image_pull_secrets_block.value.secret_id
      secret_type       = image_pull_secrets_block.value.secret_type
      username          = image_pull_secrets_block.value.username
    }
  }
  dynamic "security_context" {
    iterator = security_context_block
    for_each = var.security_context == null ? [] : [var.security_context]
    content {
      fs_group               = security_context_block.value.fs_group
      fs_group_change_policy = security_context_block.value.fs_group_change_policy
      security_context_type  = security_context_block.value.security_context_type
    }
  }
  dynamic "shape_config" {
    iterator = shape_config_block
    for_each = var.shape_config == null ? [] : [var.shape_config]
    content {
      memory_in_gbs = shape_config_block.value.memory_in_gbs
      ocpus         = shape_config_block.value.ocpus
    }
  }
  dynamic "timeouts" {
    iterator = timeouts_block
    for_each = var.timeouts == null ? [] : [var.timeouts]
    content {
      create = timeouts_block.value.create
      delete = timeouts_block.value.delete
      update = timeouts_block.value.update
    }
  }
  dynamic "vnics" {
    iterator = vnics_block
    for_each = var.vnics
    content {
      defined_tags           = vnics_block.value.defined_tags
      display_name           = vnics_block.value.display_name
      freeform_tags          = vnics_block.value.freeform_tags
      hostname_label         = vnics_block.value.hostname_label
      is_public_ip_assigned  = vnics_block.value.is_public_ip_assigned
      nsg_ids                = vnics_block.value.nsg_ids
      private_ip             = vnics_block.value.private_ip
      skip_source_dest_check = vnics_block.value.skip_source_dest_check
      subnet_id              = vnics_block.value.subnet_id
    }
  }
  dynamic "volumes" {
    iterator = volumes_block
    for_each = var.volumes
    content {
      backing_store = volumes_block.value.backing_store
      name          = volumes_block.value.name
      subnet_id     = volumes_block.value.subnet_id
      volume_type   = volumes_block.value.volume_type
      dynamic "configs" {
        iterator = configs_block
        for_each = volumes_block.value.configs
        content {
          data      = configs_block.value.data
          file_name = configs_block.value.file_name
          path      = configs_block.value.path
        }
      }
      dynamic "export" {
        iterator = export_block
        for_each = volumes_block.value.export == null ? [] : [volumes_block.value.export]
        content {
          id                  = export_block.value.id
          oci_fss_export_type = export_block.value.oci_fss_export_type
        }
      }
      dynamic "mount_command" {
        iterator = mount_command_block
        for_each = volumes_block.value.mount_command == null ? [] : [volumes_block.value.mount_command]
        content {
          dynamic "mount_options" {
            iterator = mount_options_block
            for_each = mount_command_block.value.mount_options
            content {
              option = mount_options_block.value.option
              value  = mount_options_block.value.value
            }
          }
        }
      }
      dynamic "mount_target" {
        iterator = mount_target_block
        for_each = volumes_block.value.mount_target == null ? [] : [volumes_block.value.mount_target]
        content {
          id                        = mount_target_block.value.id
          oci_fss_mount_target_type = mount_target_block.value.oci_fss_mount_target_type
        }
      }
      dynamic "security" {
        iterator = security_block
        for_each = volumes_block.value.security == null ? [] : [volumes_block.value.security]
        content {
          auth                    = security_block.value.auth
          is_encrypted_in_transit = security_block.value.is_encrypted_in_transit
        }
      }
    }
  }
}
