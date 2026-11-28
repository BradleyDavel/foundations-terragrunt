variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "key_vault_id" {
  type = string
}

variable "issuer_name" {
  type = string
}

variable "subject" {
  type = string
}

variable "dns_names" {
  type = list(string)
}

variable "validity_in_months" {
  type    = number
  default = 12
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
