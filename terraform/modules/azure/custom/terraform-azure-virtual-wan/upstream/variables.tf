variable "name" {
  type        = string
  description = "Resource name."
}

variable "resource_group_name" {
  type        = string
  description = "Existing resource group name."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}

variable "hub_address_prefix" {
  type = string
}

variable "connections" {
  type = map(object({
    virtual_network_id = string
    shared             = optional(bool, false)
  }))
  default = {}
}

