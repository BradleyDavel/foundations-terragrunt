variable "allow_major_version_upgrade" {
  type        = bool
  description = "Allow in-place upgrades when db_version changes to a higher major version. When false, changing db_version replaces the database system. This setting has no effect during creation."
  default     = null
}
variable "apply_change_mode_to_stand_alone" {
  type    = string
  default = null
}
variable "apply_config" {
  type    = string
  default = null
}
variable "compartment_id" {
  type = string
}
variable "config_id" {
  type    = string
  default = null
}
variable "db_version" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "description" {
  type    = string
  default = null
}
variable "display_name" {
  type    = string
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "instance_count" {
  type    = number
  default = null
}
variable "instance_memory_size_in_gbs" {
  type    = number
  default = null
}
variable "instance_ocpu_count" {
  type    = number
  default = null
}
variable "shape" {
  type = string
}
variable "state" {
  type    = string
  default = null
}
variable "system_type" {
  type    = string
  default = null
}
variable "upgrade_options" {
  type        = list(string)
  description = "Optional post-upgrade operations, applied only when db_version changes and allow_major_version_upgrade is true. If omitted or empty, verification and vacuum are skipped."
  default     = null
}
variable "credentials" {
  type = list(object({
    username = string,
    password_details = list(object({
      password       = optional(string),
      password_type  = string,
      secret_id      = optional(string),
      secret_version = optional(string)
    }))
  }))
  default = []
}
variable "instances_details" {
  type = list(object({
    description  = optional(string),
    display_name = optional(string),
    private_ip   = optional(string)
  }))
  default = []
}
variable "kerberos_auth_details" {
  type = list(object({
    kind = string,
    backup_credentials = optional(list(object({
      keytab_secret_id      = optional(string),
      keytab_secret_version = optional(string),
      realm_name            = optional(string)
    })), []),
    credentials = optional(list(object({
      keytab_secret_id      = optional(string),
      keytab_secret_version = optional(string),
      realm_name            = optional(string)
    })), [])
  }))
  default = []
}
variable "management_policy" {
  type = list(object({
    maintenance_window_start = optional(string),
    backup_policy = optional(list(object({
      backup_start      = optional(string),
      days_of_the_month = optional(list(number)),
      days_of_the_week  = optional(list(string)),
      kind              = optional(string),
      retention_days    = optional(number),
      copy_policy = optional(list(object({
        compartment_id   = string,
        kms_key_ids      = optional(list(string)),
        regions          = list(string),
        retention_period = optional(number)
      })), [])
    })), []),
    pitr_policy = optional(list(object({
      kind         = optional(string),
      restore_days = optional(number)
    })), [])
  }))
  default = []
}
variable "network_details" {
  type = list(object({
    is_reader_endpoint_enabled     = optional(bool),
    nsg_ids                        = optional(set(string)),
    primary_db_endpoint_private_ip = optional(string),
    subnet_id                      = string
  }))
}
variable "odsp_insight_details" {
  type = list(object({
    kind = string,
    odsp_insight_list = optional(list(object({
      insight_type             = optional(string),
      retention_period_in_days = optional(number)
    })), [])
  }))
  default = []
}
variable "patch_operations" {
  type = list(object({
    from          = optional(string),
    operation     = string,
    position      = optional(string),
    selected_item = optional(string),
    selection     = string,
    value         = optional(map(string))
  }))
  default = []
}
variable "replication_config" {
  type = list(object({
    is_rpo_enforced = optional(bool),
    rpo_in_seconds  = optional(string)
  }))
  default = []
}
variable "database_source" {
  type = list(object({
    backup_id                          = optional(string),
    db_system_id                       = optional(string),
    is_having_restore_config_overrides = optional(bool),
    primary_db_system_id               = optional(string),
    source_type                        = optional(string),
    time_to_restore                    = optional(string)
  }))
  default = []
}
variable "storage_details" {
  type = list(object({
    availability_domain   = optional(string),
    iops                  = optional(string),
    is_regionally_durable = bool,
    kms_key_id            = optional(string),
    system_type           = string
  }))
}
variable "timeouts" {
  type = object({
    create = optional(string),
    delete = optional(string),
    update = optional(string)
  })
  default = null
}
variable "naming_context" {
  description = "Cloud Posse naming context. Set enabled=false to skip resources. Native collection keys and explicit names stay literal."
  type        = any
  default     = {}
  nullable    = false
}
