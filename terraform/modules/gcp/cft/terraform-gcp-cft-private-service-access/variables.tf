variable "project_id" {
  description = "The project ID of the VPC network."
  type        = string
}

variable "network_id" {
  description = "The ID of the VPC network (e.g., google_compute_network.vpc.id)."
  type        = string
}

variable "address_name" {
  description = "Component name combined with naming_context. Upstream: address_name."
  type        = string
  default     = null
}

variable "prefix_length" {
  description = "The prefix length of the reserved IP range."
  type        = number
  default     = 16
}

variable "naming_context" {
  description = "Cloud Posse naming context. Native context inputs remain available separately. Set enabled=false to skip this module."
  type        = any
  default     = {}
  nullable    = false
}
