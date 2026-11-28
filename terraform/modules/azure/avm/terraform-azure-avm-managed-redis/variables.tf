variable "sku_name" {
  type     = string
  nullable = false
}

variable "access_policy_assignments" {
  type = map(object({
    object_id          = string
    access_policy_name = optional(string, "default")
  }))
  default  = {}
  nullable = false
}

variable "customer_managed_key_encryption" {
  type = object({
    key_encryption_key_url             = string
    identity_type                      = string
    user_assigned_identity_resource_id = optional(string)
  })
  default = null
}

variable "high_availability" {
  type    = string
  default = null
}

variable "zones" {
  type     = set(string)
  default  = []
  nullable = false
}

variable "managed_identities" {
  type = object({
    system_assigned            = optional(bool, false)
    user_assigned_resource_ids = optional(set(string), [])
  })
  default  = {}
  nullable = false
}

variable "clustering_policy" {
  type     = string
  default  = "EnterpriseCluster"
  nullable = false
}

variable "enable_non_ssl_port" {
  type     = bool
  default  = false
  nullable = false
}

variable "eviction_policy" {
  type     = string
  default  = "AllKeysLRU"
  nullable = false
}

variable "minimum_tls_version" {
  type     = string
  default  = "1.2"
  nullable = false
}

variable "public_network_access" {
  type     = string
  default  = "Disabled"
  nullable = false
}

variable "redis_modules" {
  type = list(object({
    name = string
    args = optional(string)
  }))
  default  = []
  nullable = false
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
  type = string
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

variable "private_endpoints" {
  type = map(object({
    name = optional(string, null)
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
    lock = optional(object({
      kind = string
      name = optional(string, null)
    }), null)
    tags                                    = optional(map(string), null)
    subnet_resource_id                      = string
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
