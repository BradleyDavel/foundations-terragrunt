variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "display_name" {
  type = string
}

variable "email_addresses" {
  type = list(string)
}

variable "email_subject" {
  type = string
}

variable "message" {
  type    = string
  default = null
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
