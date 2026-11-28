variable "certificates" {
  description = "Certificates."
  type = map(object({
    description = optional(string)
    labels      = optional(map(string), {})
    location    = optional(string)
    scope       = optional(string)
    self_managed = optional(object({
      pem_certificate = string
      pem_private_key = string
    }))
    managed = optional(object({
      domains            = list(string)
      dns_authorizations = optional(list(string))
      issuance_config    = optional(string)
    }))
  }))
  default  = {}
  nullable = false
}

variable "dns_authorizations" {
  description = "DNS authorizations."
  type = map(object({
    domain      = string
    description = optional(string)
    location    = optional(string)
    type        = optional(string)
    labels      = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "issuance_configs" {
  description = "Issuance configs."
  type = map(object({
    ca_pool                    = string
    description                = optional(string)
    key_algorithm              = string
    labels                     = optional(map(string), {})
    lifetime                   = string
    location                   = optional(string)
    rotation_window_percentage = number
  }))
  default  = {}
  nullable = false
}

variable "map" {
  description = "Map attributes."
  type = object({
    name        = string
    description = optional(string)
    labels      = optional(map(string), {})
    entries = optional(map(object({
      description  = optional(string)
      hostname     = optional(string)
      labels       = optional(map(string), {})
      matcher      = optional(string)
      certificates = list(string)
    })), {})
  })
  default = null
}

variable "project_id" {
  description = "Project id."
  type        = string
}

variable "naming_context" {
  description = "Cloud Posse naming context. Native context inputs remain available separately. Set enabled=false to skip this module."
  type        = any
  default     = {}
  nullable    = false
}
