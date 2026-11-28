variable "attach_point" {
  description = "Existing network attachment: supply exactly one Direct Connect gateway ID or attachment ARN. This module creates an Interconnect connection, not a Direct Connect circuit."
  type = object({
    direct_connect_gateway = optional(string)
    arn                    = optional(string)
  })
  validation {
    condition     = length([for value in [var.attach_point.direct_connect_gateway, var.attach_point.arn] : value if value != null]) == 1
    error_message = "Supply exactly one attach_point.direct_connect_gateway or attach_point.arn."
  }
}

variable "activation_key" {
  description = "Peer-generated activation key when accepting a request initiated in another cloud."
  type        = string
  default     = null
  sensitive   = true
}

variable "environment_id" {
  description = "Interconnect partner environment ID discovered for the selected AWS region; used only when AWS initiates."
  type        = string
  default     = null
}

variable "bandwidth" {
  description = "Supported connection capacity, such as 500Mbps or 1Gbps; used only when AWS initiates."
  type        = string
  default     = null
  validation {
    condition     = var.bandwidth == null ? true : can(regex("^[0-9]+[MG]bps$", var.bandwidth))
    error_message = "Use an Interconnect bandwidth such as 500Mbps or 1Gbps."
  }
}

variable "remote_account_id" {
  description = "Remote cloud account identifier, such as a GCP project number or Azure subscription ID; used only when AWS initiates."
  type        = string
  default     = null
}

variable "description" {
  description = "Connection description; defaults to the generated name."
  type        = string
  default     = null
}
