variable "namespace" {
  description = "Namespace used to build resource names."
  type        = string
}

variable "environment" {
  description = "Environment used to build resource names."
  type        = string
}

variable "name" {
  description = "Neptune cluster name component."
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources."
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC in which to create the Neptune security group."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the Neptune subnet group."
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) >= 2
    error_message = "Neptune requires at least two subnets in different Availability Zones."
  }
}

variable "allowed_security_group_ids" {
  description = "Security groups allowed to connect to Neptune."
  type        = set(string)
  default     = []
}

variable "allowed_cidr_blocks" {
  description = "IPv4 CIDR blocks allowed to connect to Neptune."
  type        = set(string)
  default     = []
}

variable "port" {
  description = "Port on which Neptune accepts connections."
  type        = number
  default     = 8182
}

variable "engine_version" {
  description = "Neptune engine version."
  type        = string
  default     = "1.4.7.0"
}

variable "instance_class" {
  description = "Instance class for each Neptune cluster instance."
  type        = string
  default     = "db.t4g.medium"
}

variable "instance_count" {
  description = "Number of Neptune instances in the cluster."
  type        = number
  default     = 1

  validation {
    condition     = var.instance_count >= 1
    error_message = "At least one Neptune instance is required."
  }
}

variable "storage_type" {
  description = "Neptune cluster storage configuration."
  type        = string
  default     = "standard"

  validation {
    condition     = contains(["standard", "iopt1"], var.storage_type)
    error_message = "Storage type must be standard or iopt1."
  }
}

variable "iam_database_authentication_enabled" {
  description = "Require IAM-authenticated Neptune requests."
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups."
  type        = number
  default     = 1
}

variable "preferred_backup_window" {
  description = "Daily UTC backup window."
  type        = string
  default     = "01:00-02:00"
}

variable "preferred_maintenance_window" {
  description = "Weekly UTC maintenance window."
  type        = string
  default     = "sun:03:00-sun:04:00"
}

variable "apply_immediately" {
  description = "Apply cluster and instance changes immediately."
  type        = bool
  default     = true
}

variable "auto_minor_version_upgrade" {
  description = "Automatically apply minor engine upgrades."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Protect the Neptune cluster from deletion."
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip creating a final snapshot when deleting the cluster."
  type        = bool
  default     = true
}

variable "enabled_cloudwatch_logs_exports" {
  description = "Neptune logs to export to CloudWatch."
  type        = list(string)
  default     = []
}

variable "cloudwatch_log_retention_days" {
  description = "Retention in days for enabled Neptune CloudWatch log exports."
  type        = number
  default     = 7
}

variable "schedule_enabled" {
  description = "Create EventBridge Scheduler schedules to start and stop the Neptune cluster."
  type        = bool
  default     = false
}

variable "schedule_timezone" {
  description = "IANA timezone used by the start and stop schedules."
  type        = string
  default     = "UTC"
}

variable "start_schedule_expression" {
  description = "EventBridge Scheduler cron expression used to start Neptune."
  type        = string
  default     = "cron(0 8 ? * MON-FRI *)"
}

variable "stop_schedule_expression" {
  description = "EventBridge Scheduler cron expression used to stop Neptune."
  type        = string
  default     = "cron(0 18 ? * MON-FRI *)"
}
