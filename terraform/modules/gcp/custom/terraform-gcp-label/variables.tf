variable "context" {
  description = "Cloud Posse naming context. Use tenant as a stable project discriminator for globally scoped names."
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
  validation {
    condition     = var.context.id_length_limit == null ? true : (var.context.id_length_limit == 0 || (var.context.id_length_limit >= 6 && floor(var.context.id_length_limit) == var.context.id_length_limit))
    error_message = "A context name limit must be zero (unset) or an integer of at least six characters."
  }
}
variable "name" {
  description = "Component name, combined with the Cloud Posse context."
  type        = string
  default     = null
}

variable "labels" {
  description = "Native GCP labels; these override generated context labels without being rewritten."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "id_length_limit" {
  description = "Resource-specific maximum, including any reserved suffix space."
  type        = number
  default     = 63
  validation {
    condition     = var.id_length_limit >= 6 && var.id_length_limit <= 63 && floor(var.id_length_limit) == var.id_length_limit
    error_message = "The GCP name limit must be between 6 and 63 characters."
  }
}

variable "include_tenant" {
  description = "Include the stable project discriminator for globally unique resource names."
  type        = bool
  default     = false
}
