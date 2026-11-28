# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/psql_db_system
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "postgresql")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_psql_db_system" "this" {
  count                            = module.label.enabled ? 1 : 0
  allow_major_version_upgrade      = var.allow_major_version_upgrade
  apply_change_mode_to_stand_alone = var.apply_change_mode_to_stand_alone
  apply_config                     = var.apply_config
  compartment_id                   = var.compartment_id
  config_id                        = var.config_id
  db_version                       = var.db_version
  defined_tags                     = var.defined_tags
  description                      = var.description
  display_name                     = module.label.id
  freeform_tags                    = module.label.tags
  instance_count                   = var.instance_count
  instance_memory_size_in_gbs      = var.instance_memory_size_in_gbs
  instance_ocpu_count              = var.instance_ocpu_count
  shape                            = var.shape
  state                            = var.state
  system_type                      = var.system_type
  upgrade_options                  = var.upgrade_options
  dynamic "credentials" {
    for_each = var.credentials
    content {
      username = credentials.value.username
      dynamic "password_details" {
        for_each = credentials.value.password_details
        content {
          password       = password_details.value.password
          password_type  = password_details.value.password_type
          secret_id      = password_details.value.secret_id
          secret_version = password_details.value.secret_version
        }
      }
    }
  }
  dynamic "instances_details" {
    for_each = var.instances_details
    content {
      description  = instances_details.value.description
      display_name = instances_details.value.display_name
      private_ip   = instances_details.value.private_ip
    }
  }
  dynamic "kerberos_auth_details" {
    for_each = var.kerberos_auth_details
    content {
      kind = kerberos_auth_details.value.kind
      dynamic "backup_credentials" {
        for_each = kerberos_auth_details.value.backup_credentials
        content {
          keytab_secret_id      = backup_credentials.value.keytab_secret_id
          keytab_secret_version = backup_credentials.value.keytab_secret_version
          realm_name            = backup_credentials.value.realm_name
        }
      }
      dynamic "credentials" {
        for_each = kerberos_auth_details.value.credentials
        content {
          keytab_secret_id      = credentials.value.keytab_secret_id
          keytab_secret_version = credentials.value.keytab_secret_version
          realm_name            = credentials.value.realm_name
        }
      }
    }
  }
  dynamic "management_policy" {
    for_each = var.management_policy
    content {
      maintenance_window_start = management_policy.value.maintenance_window_start
      dynamic "backup_policy" {
        for_each = management_policy.value.backup_policy
        content {
          backup_start      = backup_policy.value.backup_start
          days_of_the_month = backup_policy.value.days_of_the_month
          days_of_the_week  = backup_policy.value.days_of_the_week
          kind              = backup_policy.value.kind
          retention_days    = backup_policy.value.retention_days
          dynamic "copy_policy" {
            for_each = backup_policy.value.copy_policy
            content {
              compartment_id   = copy_policy.value.compartment_id
              kms_key_ids      = copy_policy.value.kms_key_ids
              regions          = copy_policy.value.regions
              retention_period = copy_policy.value.retention_period
            }
          }
        }
      }
      dynamic "pitr_policy" {
        for_each = management_policy.value.pitr_policy
        content {
          kind         = pitr_policy.value.kind
          restore_days = pitr_policy.value.restore_days
        }
      }
    }
  }
  dynamic "network_details" {
    for_each = var.network_details
    content {
      is_reader_endpoint_enabled     = network_details.value.is_reader_endpoint_enabled
      nsg_ids                        = network_details.value.nsg_ids
      primary_db_endpoint_private_ip = network_details.value.primary_db_endpoint_private_ip
      subnet_id                      = network_details.value.subnet_id
    }
  }
  dynamic "odsp_insight_details" {
    for_each = var.odsp_insight_details
    content {
      kind = odsp_insight_details.value.kind
      dynamic "odsp_insight_list" {
        for_each = odsp_insight_details.value.odsp_insight_list
        content {
          insight_type             = odsp_insight_list.value.insight_type
          retention_period_in_days = odsp_insight_list.value.retention_period_in_days
        }
      }
    }
  }
  dynamic "patch_operations" {
    for_each = var.patch_operations
    content {
      from          = patch_operations.value.from
      operation     = patch_operations.value.operation
      position      = patch_operations.value.position
      selected_item = patch_operations.value.selected_item
      selection     = patch_operations.value.selection
      value         = patch_operations.value.value
    }
  }
  dynamic "replication_config" {
    for_each = var.replication_config
    content {
      is_rpo_enforced = replication_config.value.is_rpo_enforced
      rpo_in_seconds  = replication_config.value.rpo_in_seconds
    }
  }
  dynamic "source" {
    for_each = var.database_source
    content {
      backup_id                          = source.value.backup_id
      db_system_id                       = source.value.db_system_id
      is_having_restore_config_overrides = source.value.is_having_restore_config_overrides
      primary_db_system_id               = source.value.primary_db_system_id
      source_type                        = source.value.source_type
      time_to_restore                    = source.value.time_to_restore
    }
  }
  dynamic "storage_details" {
    for_each = var.storage_details
    content {
      availability_domain   = storage_details.value.availability_domain
      iops                  = storage_details.value.iops
      is_regionally_durable = storage_details.value.is_regionally_durable
      kms_key_id            = storage_details.value.kms_key_id
      system_type           = storage_details.value.system_type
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
