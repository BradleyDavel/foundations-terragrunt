variable "vpc_id" {
  type        = string
  description = "VPC ID to deploy the broker into."
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for the broker. SINGLE_INSTANCE requires one; ACTIVE_STANDBY_MULTI_AZ requires two."
}

variable "allowed_security_group_ids" {
  type        = list(string)
  default     = []
  description = "Additional security group IDs allowed to connect to the broker."
}

variable "allowed_cidr_blocks" {
  type        = list(string)
  default     = []
  description = "CIDR blocks allowed to connect to the broker."
}

variable "additional_ingress_security_group_ids" {
  type        = list(string)
  default     = []
  description = "Additional security group IDs allowed to connect to the broker without replacing the broker security group."
}

variable "additional_ingress_cidr_blocks" {
  type        = list(string)
  default     = []
  description = "Additional CIDR blocks allowed to connect to the broker without replacing the broker security group."
}

variable "engine_type" {
  type        = string
  default     = "RabbitMQ"
  description = "Broker engine type: ActiveMQ or RabbitMQ."

  validation {
    condition     = contains(["ActiveMQ", "RabbitMQ"], var.engine_type)
    error_message = "engine_type must be ActiveMQ or RabbitMQ."
  }
}

variable "engine_version" {
  type        = string
  description = "Broker engine version (e.g. '3.13' for RabbitMQ, '5.18' for ActiveMQ)."
}

variable "host_instance_type" {
  type        = string
  default     = "mq.t3.micro"
  description = "Broker instance type (e.g. mq.t3.micro, mq.m5.large)."
}

variable "deployment_mode" {
  type        = string
  default     = "SINGLE_INSTANCE"
  description = "Deployment mode: SINGLE_INSTANCE or ACTIVE_STANDBY_MULTI_AZ."

  validation {
    condition     = contains(["SINGLE_INSTANCE", "ACTIVE_STANDBY_MULTI_AZ"], var.deployment_mode)
    error_message = "deployment_mode must be SINGLE_INSTANCE or ACTIVE_STANDBY_MULTI_AZ."
  }
}

variable "publicly_accessible" {
  type        = bool
  default     = false
  description = "Whether the broker is publicly accessible."
}

variable "apply_immediately" {
  type        = bool
  default     = false
  description = "Apply changes immediately rather than during the next maintenance window."
}

variable "auto_minor_version_upgrade" {
  type        = bool
  default     = true
  description = "Automatically upgrade to new minor engine versions during the maintenance window."
}

# =============================================================================
# Maintenance window
# =============================================================================

variable "maintenance_day_of_week" {
  type        = string
  default     = "SUNDAY"
  description = "Day of the week for the maintenance window (e.g. MONDAY, SUNDAY)."
}

variable "maintenance_time_of_day" {
  type        = string
  default     = "03:00"
  description = "Time of day for the maintenance window in HH:MM format (24h UTC)."
}

variable "maintenance_time_zone" {
  type        = string
  default     = "UTC"
  description = "Time zone for the maintenance window."
}

# =============================================================================
# Encryption
# =============================================================================

variable "encryption_enabled" {
  type        = bool
  default     = true
  description = "Whether to enable at-rest encryption."
}

variable "use_aws_owned_key" {
  type        = bool
  default     = true
  description = "Use an AWS-owned KMS key for encryption. Set to false to use a customer-managed key."
}

variable "kms_key_id" {
  type        = string
  default     = null
  description = "Customer-managed KMS key ID for at-rest encryption. Only used when use_aws_owned_key = false."
}

# =============================================================================
# Logging
# =============================================================================

variable "general_log_enabled" {
  type        = bool
  default     = true
  description = "Enable general (info) log output to CloudWatch Logs."
}

variable "audit_log_enabled" {
  type        = bool
  default     = false
  description = "Enable audit log output to CloudWatch Logs. ActiveMQ only — ignored for RabbitMQ."
}

# =============================================================================
# Credentials — SSM Parameter Store
# =============================================================================

variable "ssm_parameters_enabled" {
  type        = bool
  default     = true
  description = "Store broker credentials (username, password, endpoint) in SSM Parameter Store."
}

variable "ssm_path" {
  type        = string
  default     = "mq"
  description = "SSM parameter path prefix. Parameters are stored as /<ssm_path>/username, /<ssm_path>/password, /<ssm_path>/endpoint."
}

# =============================================================================
# Credentials — Secrets Manager
# =============================================================================

variable "mq_secret_enabled" {
  type        = bool
  default     = false
  description = "Store broker credentials as a single JSON secret in AWS Secrets Manager."
}

variable "mq_secret_name" {
  type        = string
  default     = null
  description = "Custom Secrets Manager secret name. Defaults to '<module-id>-mq' when null."
}

variable "mq_secret_recovery_window_in_days" {
  type        = number
  default     = 0
  description = "Days to retain the secret after deletion before permanent removal. 0 = immediate deletion."
}
