variable "routing" {
  type = object({
    associated_route_table     = string
    propagated_route_table_ids = list(string)
  })
  default     = null
  description = "VPN branch association and the route tables that learn its prefixes."
}

variable "name" {
  type        = string
  default     = null
  description = "Component name; combined with context to generate the Azure resource name."
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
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

variable "context" {
  type        = any
  default     = {}
  description = "Cloud Posse naming context; put the account/subscription discriminator in tenant. Azure resource name restrictions take precedence over formatting settings."
  nullable    = false
}
