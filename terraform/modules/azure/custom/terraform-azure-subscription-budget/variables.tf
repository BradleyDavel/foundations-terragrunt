variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "amount" {
  type = number
}

variable "start_date" {
  type = string
}

variable "end_date" {
  type    = string
  default = null
}

variable "notifications" {
  type = map(object({ threshold = number, contact_emails = optional(list(string), []), contact_groups = optional(list(string), []), threshold_type = optional(string, "Actual") }))
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
