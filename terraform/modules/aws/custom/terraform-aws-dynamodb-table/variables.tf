variable "table_name" {
  type        = string
  description = "DynamoDB table name."
}

variable "hash_key" {
  type        = string
  description = "Partition key attribute name."
}

variable "range_key" {
  type        = string
  description = "Sort key attribute name. Empty string for a table with no sort key."
  default     = ""
}

# NOT `attributes` — context.tf already declares that name for null-label's
# naming segments, and Terraform requires variable names to be unique per module.
variable "key_attributes" {
  type = list(object({
    name = string
    type = string # S | N | B
  }))
  description = "Key attribute definitions. Only key attributes are declared in DynamoDB."
}

variable "billing_mode" {
  type        = string
  description = "PAY_PER_REQUEST or PROVISIONED. On-demand suits a weekly burst workload."
  default     = "PAY_PER_REQUEST"

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.billing_mode)
    error_message = "billing_mode must be PAY_PER_REQUEST or PROVISIONED."
  }
}

variable "ttl_attribute_name" {
  type        = string
  description = "Attribute holding the epoch-seconds expiry. Empty string disables TTL."
  default     = ""
}

variable "point_in_time_recovery_enabled" {
  type        = bool
  description = "Enable PITR backups."
  default     = true
}

variable "deletion_protection_enabled" {
  type        = bool
  description = "Block accidental table deletion."
  default     = true
}

variable "server_side_encryption_kms_key_arn" {
  type        = string
  description = "Customer-managed KMS key ARN. Empty string uses the AWS-owned key."
  default     = ""
}
