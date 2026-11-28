variable "location" {
  type     = string
  nullable = false
}

variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "network_interface_name" {
  type = string
}

variable "private_connection_resource_id" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "subnet_resource_id" {
  type = string
}

variable "application_security_group_association_ids" {
  type    = set(string)
  default = []
}

variable "enable_telemetry" {
  type    = bool
  default = true
}

variable "ip_configurations" {
  type = map(object({
    name               = string
    private_ip_address = string
    subresource_name   = string
    member_name        = optional(string, "default")
  }))
  default = {}
}

variable "lock" {
  type = object({
    name = optional(string, null)
    kind = string
  })
  default = null
}

variable "private_dns_zone_group_name" {
  type    = string
  default = null
}

variable "private_dns_zone_resource_ids" {
  type    = list(string)
  default = []
}

variable "private_service_connection_name" {
  type    = string
  default = null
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

variable "subresource_names" {
  type    = list(string)
  default = null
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
