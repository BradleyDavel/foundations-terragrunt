variable "arm_role_receivers" {
  type = map(object({
    name                    = string
    role_id                 = string
    use_common_alert_schema = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "automation_runbook_receivers" {
  type = map(object({
    automation_account_id   = string
    runbook_name            = string
    webhook_resource_id     = string
    is_global_runbook       = optional(bool, false)
    name                    = optional(string, null)
    service_uri             = optional(string, null)
    use_common_alert_schema = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "azure_app_push_receivers" {
  type = map(object({
    name          = string
    email_address = string
  }))
  default  = {}
  nullable = false
}

variable "azure_function_receivers" {
  type = map(object({
    name                     = string
    function_app_resource_id = string
    function_name            = string
    http_trigger_url         = string
    use_common_alert_schema  = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "email_receivers" {
  type = map(object({
    name                    = string
    email_address           = string
    use_common_alert_schema = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "event_hub_receivers" {
  type = map(object({
    name                    = string
    event_hub_namespace     = string
    event_hub_name          = string
    subscription_id         = string
    tenant_id               = optional(string, null)
    use_common_alert_schema = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "itsm_receivers" {
  type = map(object({
    name                 = string
    workspace_id         = string
    connection_id        = string
    ticket_configuration = string
    region               = string
  }))
  default  = {}
  nullable = false
}

variable "logic_app_receivers" {
  type = map(object({
    name                    = string
    resource_id             = string
    callback_url            = string
    use_common_alert_schema = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "sms_receivers" {
  type = map(object({
    name         = string
    country_code = string
    phone_number = string
  }))
  default  = {}
  nullable = false
}

variable "voice_receivers" {
  type = map(object({
    name         = string
    country_code = string
    phone_number = string
  }))
  default  = {}
  nullable = false
}

variable "webhook_receivers" {
  type = map(object({
    name                    = string
    service_uri             = string
    use_common_alert_schema = optional(bool, false)
    use_aad_auth            = optional(bool, false)
    object_id               = optional(string, null)
    identifier_uri          = optional(string, null)
    tenant_id               = optional(string, null)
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

variable "parent_id" {
  type     = string
  nullable = false
}

variable "short_name" {
  type     = string
  nullable = false
}

variable "enable_telemetry" {
  type     = bool
  default  = true
  nullable = false
}

variable "enabled" {
  type     = bool
  default  = true
  nullable = false
}

variable "ignore_body_changes" {
  type = object({
    insights_action_groups         = optional(list(string), [])
    authorization_locks            = optional(list(string), [])
    authorization_role_assignments = optional(list(string), [])
  })
  default  = {}
  nullable = false
}

variable "lock" {
  type = object({
    kind  = string
    name  = optional(string, null)
    notes = optional(string, null)
  })
  default = null
}

variable "resource_types" {
  type = object({
    insights_action_groups         = optional(string, "Microsoft.Insights/actionGroups@2023-01-01")
    authorization_locks            = optional(string, "Microsoft.Authorization/locks@2020-05-01")
    authorization_role_assignments = optional(string, "Microsoft.Authorization/roleAssignments@2022-04-01")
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

variable "role_assignments" {
  type = map(object({
    name                                   = optional(string, null)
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

variable "timeouts" {
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
