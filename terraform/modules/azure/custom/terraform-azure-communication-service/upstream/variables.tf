variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "data_location" {
  type        = string
  description = "Communication Services data geography, such as Europe or United States."
}

variable "email_domain_id" {
  type        = string
  default     = null
  description = "Verified email domain resource ID from the AVM Email Communication Service. Leave null until verification completes."
}

variable "tags" {
  type    = map(string)
  default = {}
}

