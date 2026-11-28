variable "project_id" {
  description = "Project owning the Partner Cross-Cloud Interconnect transport."
  type        = string
}
variable "region" {
  description = "Google Cloud region with a supported remote transport profile."
  type        = string
}
variable "remote_profile" {
  description = "Full remoteTransportProfiles resource URL discovered for the chosen region and remote cloud."
  type        = string
}
variable "network" {
  description = "Existing VPC network resource URL for peering connectivity; mutually exclusive with hub."
  type        = string
  default     = null
}
variable "hub" {
  description = "Existing NCC hub resource URL in the transport project; mutually exclusive with network."
  type        = string
  default     = null
}
variable "remote_account_id" {
  description = "Remote cloud account identifier, such as the AWS account ID."
  type        = string
  default     = null
}
variable "bandwidth" {
  description = "Bandwidth enum supported by the selected remote transport profile, such as BPS_1G."
  type        = string
  default     = null
}
variable "advertised_routes" {
  description = "Explicit IPv4/IPv6 prefixes advertised to the remote cloud. Empty means no explicit prefixes are advertised."
  type        = list(string)
  default     = []
  validation {
    condition     = alltrue([for prefix in var.advertised_routes : can(cidrhost(prefix, 0))])
    error_message = "Advertised routes must be valid IPv4 or IPv6 CIDR prefixes."
  }
}
variable "provided_activation_key" {
  description = "Remote-generated activation key for profiles supporting an INPUT key flow."
  type        = string
  default     = null
  sensitive   = true
}
variable "psc_routing_enabled" {
  description = "Create a routing VPC spoke for Private Service Connect when using NCC."
  type        = bool
  default     = null
}
variable "auto_accept" {
  description = "Whether the service automatically accepts proposed connectivity resources."
  type        = bool
  default     = null
}
variable "stack_type" {
  description = "Transport IP stack type."
  type        = string
  default     = "IPV4_ONLY"
  validation {
    condition     = contains(["IPV4_ONLY", "IPV4_IPV6"], var.stack_type)
    error_message = "Use IPV4_ONLY or IPV4_IPV6."
  }
}
variable "deletion_policy" {
  description = "Native deletion policy for the transport."
  type        = string
  default     = "DELETE"
  validation {
    condition     = contains(["DELETE", "PREVENT", "ABANDON"], var.deletion_policy)
    error_message = "Use DELETE, PREVENT or ABANDON."
  }
}
variable "description" {
  description = "Optional transport description."
  type        = string
  default     = null
}
variable "name" {
  description = "Component name combined with naming_context."
  type        = string
  default     = "cross-cloud-interconnect"
}
variable "labels" {
  description = "Native resource labels merged with naming_context."
  type        = map(string)
  default     = {}
}
variable "naming_context" {
  description = "Cloud Posse naming context inherited from root.hcl."
  type        = any
  default     = {}
}
