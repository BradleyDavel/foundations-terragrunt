variable "compartment_id" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "dnssec_state" {
  type    = string
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "name" {
  type = string
}
variable "resolution_mode" {
  type    = string
  default = null
}
variable "scope" {
  type    = string
  default = null
}
variable "view_id" {
  type    = string
  default = null
}
variable "zone_type" {
  type = string
}
variable "external_downstreams" {
  type = list(object({
    address     = string,
    port        = optional(number),
    tsig_key_id = optional(string)
  }))
  default = []
}
variable "external_masters" {
  type = list(object({
    address     = string,
    port        = optional(number),
    tsig_key_id = optional(string)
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
