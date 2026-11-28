variable "compartment_id" {
  type = string
}
variable "config" {
  type    = map(string)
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
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "network_security_group_ids" {
  type    = set(string)
  default = null
}
variable "security_attributes" {
  type    = map(string)
  default = null
}
variable "shape" {
  type    = string
  default = null
}
variable "subnet_ids" {
  type = list(string)
}
variable "syslog_url" {
  type    = string
  default = null
}
variable "image_policy_config" {
  type = list(object({
    is_policy_enabled = bool,
    key_details = optional(list(object({
      kms_key_id = string
    })), [])
  }))
  default = []
}
variable "logging" {
  type = list(object({
    line_format = optional(string)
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
variable "trace_config" {
  type = list(object({
    domain_id  = optional(string),
    is_enabled = optional(bool)
  }))
  default = []
}
variable "naming_context" {
  description = "Cloud Posse naming context. Set enabled=false to skip resources. Native collection keys and explicit names stay literal."
  type        = any
  default     = {}
  nullable    = false
}
