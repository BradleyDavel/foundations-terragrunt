variable "access_type" {
  type    = string
  default = null
}
variable "auto_tiering" {
  type    = string
  default = null
}
variable "bucket_scope" {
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
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "is_bucket_key_enabled" {
  type    = bool
  default = null
}
variable "kms_key_id" {
  type    = string
  default = null
}
variable "metadata" {
  type    = map(string)
  default = null
}
variable "name" {
  type    = string
  default = null
}
variable "namespace" {
  type = string
}
variable "object_events_enabled" {
  type    = bool
  default = null
}
variable "storage_tier" {
  type    = string
  default = null
}
variable "versioning" {
  type    = string
  default = null
}
variable "retention_rules" {
  type = set(object({
    display_name     = string,
    time_rule_locked = optional(string),
    duration = optional(list(object({
      time_amount = string,
      time_unit   = string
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
