variable "compartment_id" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "description" {
  type    = string
  default = null
}
variable "enable_auto_generation" {
  type    = bool
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "key_id" {
  type = string
}
variable "metadata" {
  type    = map(string)
  default = null
}
variable "secret_name" {
  type    = string
  default = null
}
variable "vault_id" {
  type = string
}
variable "replication_config" {
  type = list(object({
    is_write_forward_enabled = optional(bool),
    replication_targets = list(object({
      target_key_id   = string,
      target_region   = string,
      target_vault_id = string
    }))
  }))
  default = []
}
variable "rotation_config" {
  type = list(object({
    is_scheduled_rotation_enabled = optional(bool),
    rotation_interval             = optional(string),
    target_system_details = list(object({
      adb_id             = optional(string),
      function_id        = optional(string),
      target_system_type = string
    }))
  }))
  default = []
}
variable "secret_content" {
  type = list(object({
    content      = optional(string),
    content_type = string,
    name         = optional(string),
    stage        = optional(string)
  }))
  default   = []
  sensitive = true
}
variable "secret_generation_context" {
  type = list(object({
    generation_template = string,
    generation_type     = string,
    passphrase_length   = optional(number),
    secret_template     = optional(string)
  }))
  default = []
}
variable "secret_rules" {
  type = list(object({
    is_enforced_on_deleted_secret_versions        = optional(bool),
    is_secret_content_retrieval_blocked_on_expiry = optional(bool),
    rule_type                                     = string,
    secret_version_expiry_interval                = optional(string),
    time_of_absolute_expiry                       = optional(string)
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
