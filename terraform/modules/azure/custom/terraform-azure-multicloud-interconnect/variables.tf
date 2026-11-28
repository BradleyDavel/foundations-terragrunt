variable "parent_id" {
  description = "Resource group ID in the owning subscription."
  type        = string
}
variable "location" {
  description = "Azure region supporting Multicloud Interconnect."
  type        = string
}
variable "peering_location" {
  description = "Remote cloud region identifier from Azure's Multicloud Interconnect region mapping."
  type        = string
}
variable "partner_account_id" {
  description = "Remote account ID when initiating in Azure; mutually exclusive with activation_key."
  type        = string
  default     = null
}
variable "activation_key" {
  description = "Peer-generated activation key when accepting a connection initiated in another cloud."
  type        = string
  default     = null
  sensitive   = true
}
variable "bandwidth_in_mbps" {
  description = "Connection capacity in Mbps. Azure's initial preview supports 1000 Mbps."
  type        = number
  default     = 1000
  validation {
    condition     = var.bandwidth_in_mbps > 0 && floor(var.bandwidth_in_mbps) == var.bandwidth_in_mbps
    error_message = "Bandwidth must be a positive whole number of Mbps supported by the selected region."
  }
}
variable "service_provider_name" {
  description = "Remote cloud provider name from Azure's supported provider list."
  type        = string
  default     = "AWS"
}
variable "name" {
  description = "Component name combined with the naming context."
  type        = string
  default     = "multicloud-interconnect"
}
variable "tags" {
  description = "Resource tags merged with the naming context."
  type        = map(string)
  default     = {}
}
variable "context" {
  description = "Cloud Posse naming context inherited from root.hcl."
  type        = any
  default     = {}
}
