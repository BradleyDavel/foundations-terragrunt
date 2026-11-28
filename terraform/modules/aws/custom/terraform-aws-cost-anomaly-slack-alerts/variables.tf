variable "enabled" {
  type        = bool
  default     = true
  description = "Set to false to prevent this module from creating resources."
}

variable "name" {
  type        = string
  description = "Base name used for the Cost Anomaly subscription and SNS topic."
}

variable "monitor_arn_list" {
  type        = list(string)
  description = "Cost Anomaly Detection monitor ARNs to attach to the alert subscription."

  validation {
    condition     = length(var.monitor_arn_list) > 0
    error_message = "At least one Cost Anomaly Detection monitor ARN is required."
  }
}

variable "create_anomaly_subscription" {
  type        = bool
  default     = true
  description = "Whether to create the Cost Anomaly Detection subscription that publishes to SNS."
}

variable "create_sns_topic" {
  type        = bool
  default     = true
  description = "Whether to create the SNS topic for Cost Anomaly Detection notifications."
}

variable "sns_topic_name" {
  type        = string
  default     = null
  description = "Optional explicit SNS topic name. Defaults to name."
}

variable "sns_topic_display_name" {
  type        = string
  default     = null
  description = "Optional SNS topic display name."
}

variable "sns_topic_kms_master_key_id" {
  type        = string
  default     = null
  description = "Optional KMS key ID/ARN/alias for SNS server-side encryption. Leave null for an unencrypted topic, matching the basic AWS Cost Anomaly Detection guide."
}

variable "sns_topic_arn" {
  type        = string
  default     = null
  description = "Existing SNS topic ARN to use when create_sns_topic is false."
}

variable "anomaly_subscription_name" {
  type        = string
  default     = null
  description = "Optional explicit Cost Anomaly Detection subscription name. Defaults to name."
}

variable "anomaly_threshold" {
  type        = number
  default     = 0
  description = "Absolute dollar threshold for anomaly notifications. This is rendered as an ANOMALY_TOTAL_IMPACT_ABSOLUTE threshold expression for AWS provider v6."
}

variable "anomaly_threshold_percentage" {
  type        = number
  default     = null
  description = "Optional percentage threshold (ANOMALY_TOTAL_IMPACT_PERCENTAGE). When set, an anomaly must meet both this and anomaly_threshold."
}

variable "notification_frequency" {
  type        = string
  default     = "IMMEDIATE"
  description = "Cost Anomaly Detection alert frequency. SNS subscribers require IMMEDIATE."

  validation {
    condition     = contains(["IMMEDIATE", "DAILY", "WEEKLY"], var.notification_frequency)
    error_message = "Allowed values: IMMEDIATE, DAILY, WEEKLY."
  }
}

variable "manage_sns_topic_policy" {
  type        = bool
  default     = false
  description = "Whether to replace the SNS topic access policy with one that permits Cost Anomaly Detection publishing when using an external topic. Created topics always get this policy."
}

variable "source_account_id" {
  type        = string
  default     = null
  description = "AWS account ID to allow in the SNS aws:SourceAccount condition. Defaults to the current caller account."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to created resources that support tags."
}
