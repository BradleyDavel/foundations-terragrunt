variable "certificate_id" {
  type    = string
  default = null
}
variable "compartment_id" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "display_name" {
  type    = string
  default = null
}
variable "endpoint_type" {
  type = string
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "ip_mode" {
  type    = string
  default = null
}
variable "is_lock_override" {
  type    = bool
  default = null
}
variable "network_security_group_ids" {
  type    = set(string)
  default = null
}
variable "subnet_id" {
  type = string
}
variable "ca_bundles" {
  type = list(object({
    ca_bundle_id             = optional(string),
    certificate_authority_id = optional(string),
    type                     = string
  }))
  default = []
}
variable "ipv4address_configuration" {
  type = list(object({
    reserved_ip_ids = optional(list(string))
  }))
  default = []
}
variable "ipv6address_configuration" {
  type = list(object({
    addresses    = optional(list(string)),
    subnet_cidrs = optional(list(string))
  }))
  default = []
}
variable "locks" {
  type = list(object({
    message = optional(string),
    type    = string
  }))
  default = []
}
variable "response_cache_details" {
  type = list(object({
    authentication_secret_id             = optional(string),
    authentication_secret_version_number = optional(string),
    connect_timeout_in_ms                = optional(number),
    is_ssl_enabled                       = optional(bool),
    is_ssl_verify_disabled               = optional(bool),
    read_timeout_in_ms                   = optional(number),
    send_timeout_in_ms                   = optional(number),
    type                                 = string,
    servers = optional(list(object({
      host = optional(string),
      port = optional(number)
    })), [])
  }))
  default = []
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
