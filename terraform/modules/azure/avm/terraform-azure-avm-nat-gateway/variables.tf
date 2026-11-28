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

variable "enable_telemetry" {
  type     = bool
  default  = true
  nullable = false
}

variable "idle_timeout_in_minutes" {
  type    = number
  default = 4
}

variable "lock" {
  type = object({
    kind = string
    name = optional(string, null)
  })
  default = null
}

variable "public_ip_configuration" {
  type = map(object({
    allocation_method       = optional(string, "Static")
    ddos_protection_mode    = optional(string, "VirtualNetworkInherited")
    ddos_protection_plan_id = optional(string)
    domain_name_label       = optional(string)
    idle_timeout_in_minutes = optional(number, 30)
    inherit_tags            = optional(bool, false)
    ip_version              = optional(string, "IPv4")
    lock = optional(object({
      kind = string
      name = optional(string, null)
    }), null)
    sku      = optional(string, "StandardV2")
    sku_tier = optional(string, "Regional")
    tags     = optional(map(string), null)
    zones    = optional(list(string), ["1", "2", "3"])
  }))
  default  = {}
  nullable = false
}

variable "public_ip_prefix_resource_ids" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "public_ip_prefix_v6_resource_ids" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "public_ip_resource_ids" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "public_ip_v6_resource_ids" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "public_ips" {
  type = map(object({
    name = string
  }))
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

variable "sku_name" {
  type    = string
  default = "StandardV2"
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

variable "zones" {
  type    = set(string)
  default = null
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
