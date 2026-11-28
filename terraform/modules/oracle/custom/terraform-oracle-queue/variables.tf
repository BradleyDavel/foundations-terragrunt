variable "channel_consumption_limit" {
  type    = number
  default = null
}
variable "compartment_id" {
  type = string
}
variable "custom_encryption_key_id" {
  type    = string
  default = null
}
variable "dead_letter_queue_delivery_count" {
  type    = number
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
variable "purge_trigger" {
  type    = number
  default = null
}
variable "purge_type" {
  type    = string
  default = null
}
variable "retention_in_seconds" {
  type    = number
  default = null
}
variable "timeout_in_seconds" {
  type    = number
  default = null
}
variable "visibility_in_seconds" {
  type    = number
  default = null
}
variable "capabilities" {
  type = list(object({
    is_primary_consumer_group_enabled                       = optional(bool),
    primary_consumer_group_dead_letter_queue_delivery_count = optional(number),
    primary_consumer_group_display_name                     = optional(string),
    primary_consumer_group_filter                           = optional(string),
    type                                                    = optional(string)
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
