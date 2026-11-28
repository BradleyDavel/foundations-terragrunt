variable "data_location" {
  type     = string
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

variable "email_communication_service_domain_sender_usernames" {
  type = map(object({
    name                                        = string
    email_communication_service_domain_name_key = string
    display_name                                = optional(string, "")
  }))
  default  = {}
  nullable = false
}

variable "email_communication_service_domains" {
  type = map(object({
    name                             = string
    domain_management                = string
    user_engagement_tracking_enabled = optional(bool, false)
    tags                             = optional(map(string), null)
  }))
  default  = {}
  nullable = false
}

variable "enable_telemetry" {
  type     = bool
  default  = true
  nullable = false
}

variable "ignore_body_changes" {
  type = object({
    communication_email_services   = optional(list(string), [])
    authorization_locks            = optional(list(string), [])
    authorization_role_assignments = optional(list(string), [])
    communication_email_services_domains = optional(object({
      communication_email_services_domains = optional(list(string), [])
    }), {})
    communication_email_services_domains_sender_usernames = optional(object({
      communication_email_services_domains_sender_usernames = optional(list(string), [])
    }), {})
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
    communication_email_services   = optional(string, "Microsoft.Communication/emailServices@2023-03-31")
    authorization_locks            = optional(string, "Microsoft.Authorization/locks@2020-05-01")
    authorization_role_assignments = optional(string, "Microsoft.Authorization/roleAssignments@2022-04-01")
    communication_email_services_domains = optional(object({
      communication_email_services_domains = optional(string)
    }), {})
    communication_email_services_domains_sender_usernames = optional(object({
      communication_email_services_domains_sender_usernames = optional(string)
    }), {})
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
