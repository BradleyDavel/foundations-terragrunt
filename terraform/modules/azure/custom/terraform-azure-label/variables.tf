variable "context" {
  description = "Cloud Posse naming context. Use tenant as a stable account/subscription discriminator for globally scoped names."
  type = object({
    enabled             = optional(bool, true)
    namespace           = optional(string)
    tenant              = optional(string)
    environment         = optional(string)
    stage               = optional(string)
    name                = optional(string)
    delimiter           = optional(string)
    attributes          = optional(list(string), [])
    tags                = optional(map(string), {})
    additional_tag_map  = optional(map(string), {})
    regex_replace_chars = optional(string)
    label_order         = optional(list(string), [])
    id_length_limit     = optional(number)
    label_key_case      = optional(string)
    label_value_case    = optional(string)
    descriptor_formats  = optional(any, {})
    labels_as_tags      = optional(set(string), ["unset"])
  })
  default  = {}
  nullable = false
}
variable "name" {
  type    = string
  default = null
}
variable "tags" {
  type     = map(string)
  default  = {}
  nullable = false
}
variable "id_length_limit" {
  type = number
  validation {
    condition     = var.id_length_limit >= 6
    error_message = "The resource name limit must be at least six characters."
  }
}
variable "delimiter" {
  type    = string
  default = "-"
  validation {
    condition     = contains(["", "-"], var.delimiter)
    error_message = "Azure names use a hyphen or no delimiter."
  }
}
variable "include_tenant" {
  type    = bool
  default = false
}
