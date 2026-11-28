variable "availability_domain" {
  type = string
}
variable "compartment_id" {
  type = string
}
variable "container_restart_policy" {
  type    = string
  default = null
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "display_name" {
  type    = string
  default = null
}
variable "fault_domain" {
  type    = string
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "graceful_shutdown_timeout_in_seconds" {
  type    = string
  default = null
}
variable "shape" {
  type = string
}
variable "state" {
  type    = string
  default = null
}
variable "containers" {
  type = list(object({
    arguments                      = optional(list(string))
    command                        = optional(list(string))
    defined_tags                   = optional(map(string))
    display_name                   = optional(string)
    environment_variables          = optional(map(string))
    freeform_tags                  = optional(map(string))
    image_url                      = string
    is_resource_principal_disabled = optional(bool)
    working_directory              = optional(string)
    health_checks = optional(list(object({
      failure_action           = optional(string)
      failure_threshold        = optional(number)
      health_check_type        = string
      initial_delay_in_seconds = optional(number)
      interval_in_seconds      = optional(number)
      name                     = optional(string)
      path                     = optional(string)
      port                     = optional(number)
      status                   = optional(string)
      status_details           = optional(string)
      success_threshold        = optional(number)
      timeout_in_seconds       = optional(number)
      headers = optional(list(object({
        name  = optional(string)
        value = optional(string)
      })), [])
    })), [])
    resource_config = optional(object({
      memory_limit_in_gbs = optional(number)
      vcpus_limit         = optional(number)
    }))
    security_context = optional(object({
      is_non_root_user_check_enabled = optional(bool)
      is_root_file_system_readonly   = optional(bool)
      run_as_group                   = optional(number)
      run_as_user                    = optional(number)
      security_context_type          = optional(string)
      capabilities = optional(object({
        add_capabilities  = optional(list(string))
        drop_capabilities = optional(list(string))
      }))
    }))
    volume_mounts = optional(list(object({
      is_read_only = optional(bool)
      mount_path   = string
      partition    = optional(number)
      sub_path     = optional(string)
      volume_name  = string
    })), [])
  }))
  validation {
    condition     = length(var.containers) >= 1
    error_message = "Provide at least 1 containers entry."
  }
}
variable "dns_config" {
  type = object({
    nameservers = optional(list(string))
    options     = optional(list(string))
    searches    = optional(list(string))
  })
  default = null
}
variable "image_pull_secrets" {
  type = list(object({
    password          = optional(string)
    registry_endpoint = string
    secret_id         = optional(string)
    secret_type       = string
    username          = optional(string)
  }))
  default   = []
  sensitive = true
}
variable "security_context" {
  type = object({
    fs_group               = optional(number)
    fs_group_change_policy = optional(string)
    security_context_type  = optional(string)
  })
  default = null
}
variable "shape_config" {
  type = object({
    memory_in_gbs = optional(number)
    ocpus         = number
  })
}
variable "timeouts" {
  type = object({
    create = optional(string)
    delete = optional(string)
    update = optional(string)
  })
  default = null
}
variable "vnics" {
  type = list(object({
    defined_tags           = optional(map(string))
    display_name           = optional(string)
    freeform_tags          = optional(map(string))
    hostname_label         = optional(string)
    is_public_ip_assigned  = optional(bool, false)
    nsg_ids                = optional(set(string))
    private_ip             = optional(string)
    skip_source_dest_check = optional(bool)
    subnet_id              = string
  }))
  validation {
    condition     = length(var.vnics) >= 1
    error_message = "Provide at least 1 vnics entry."
  }
}
variable "volumes" {
  type = list(object({
    backing_store = optional(string)
    name          = string
    subnet_id     = optional(string)
    volume_type   = string
    configs = optional(list(object({
      data      = optional(string)
      file_name = optional(string)
      path      = optional(string)
    })), [])
    export = optional(object({
      id                  = string
      oci_fss_export_type = optional(string)
    }))
    mount_command = optional(object({
      mount_options = optional(list(object({
        option = optional(string)
        value  = optional(string)
      })), [])
    }))
    mount_target = optional(object({
      id                        = string
      oci_fss_mount_target_type = optional(string)
    }))
    security = optional(object({
      auth                    = optional(string)
      is_encrypted_in_transit = optional(bool)
    }))
  }))
  default = []
}
variable "naming_context" {
  description = "Cloud Posse naming context inherited from root.hcl."
  type        = any
  default     = {}
  nullable    = false
}
