variable "compartment_id" {
  description = "compartment id where to create all resources"
  type        = string
  # no default value, asking user to explicitly set this variable's value. see codingconventions.adoc
}

variable "drg_compartment_id" {
  description = "compartment id where the DRG is located"
  type        = string
  default     = null
}

variable "label_prefix" {
  description = "a string that will be prepended to all resources"
  type        = string
  default     = "none"
}

variable "freeform_tags" {
  description = "simple key-value pairs to tag the created resources using freeform OCI Free-form tags."
  type        = map(any)
  default = {
    terraformed = "Please do not edit manually"
    module      = "oracle-terraform-modules/vcn/oci//modules/drg"
  }
}

variable "defined_tags" {
  description = "predefined and scoped to a namespace to tag the created resources using OCI Defined tags."
  type        = map(any)
  default     = null
}

variable "drg_display_name" {
  description = "(Updatable) Name of Dynamic Routing Gateway. Does not have to be unique."
  type        = string
  default     = null

  validation {
    condition     = var.drg_display_name == null ? true : (length(var.drg_display_name) > 0)
    error_message = "The drg_display_name value cannot be an empty string."
  }
}

variable "drg_vcn_attachments" {
  description = "The OCID of the network resource attached to the DRG"
  type        = map(any)
  default     = null
}

variable "drg_id" {
  description = "ID of an external created DRG"
  type        = string
  default     = null
}

variable "remote_peering_connections" {
  description = "List of parameters to add and optionally peer to remote peering connections"
  type        = map(any)
  default     = null
}

variable "naming_context" {
  description = "Cloud Posse naming context. Set enabled=false to skip resources. Native collection keys and explicit names stay literal."
  type        = any
  default     = {}
  nullable    = false
}
