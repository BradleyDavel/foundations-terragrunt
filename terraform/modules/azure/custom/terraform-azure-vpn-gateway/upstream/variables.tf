variable "routing" {
  type = object({
    associated_route_table     = string
    propagated_route_table_ids = list(string)
  })
  default = null
}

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

variable "virtual_hub_id" {
  type = string
}

variable "virtual_wan_id" {
  type = string
}

variable "scale_unit" {
  type    = number
  default = 1
}

variable "sites" {
  type = map(object({
    ip_address    = string
    address_cidrs = list(string)
    bgp           = optional(object({ asn = number, peering_address = string }))
  }))
  default = {}
}

variable "shared_keys" {
  type      = map(string)
  default   = {}
  sensitive = true
}

