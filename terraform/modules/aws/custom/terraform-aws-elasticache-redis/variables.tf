# ---------------------------------------------------------------------------
# Network
# ---------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID to place the ElastiCache cluster in."
}

variable "subnets" {
  type        = list(string)
  description = "Subnet IDs for the ElastiCache subnet group."
}

# ---------------------------------------------------------------------------
# Sizing
# ---------------------------------------------------------------------------
variable "cluster_size" {
  type        = number
  default     = 1
  description = "Number of nodes in the ElastiCache cluster."
}

variable "instance_type" {
  type        = string
  default     = "cache.t3.micro"
  description = "ElastiCache instance type."
}

# ---------------------------------------------------------------------------
# Engine
# ---------------------------------------------------------------------------
variable "engine_version" {
  type        = string
  default     = "7.1"
  description = "Redis engine version."
}

variable "family" {
  type        = string
  default     = "redis7"
  description = "Redis parameter group family."
}

# ---------------------------------------------------------------------------
# Encryption
# ---------------------------------------------------------------------------
variable "at_rest_encryption_enabled" {
  type        = bool
  default     = true
  description = "Enable AES-256 encryption at rest."
}

variable "transit_encryption_enabled" {
  type        = bool
  default     = true
  description = "Enable TLS in-transit encryption."
}

# ---------------------------------------------------------------------------
# High availability
# ---------------------------------------------------------------------------
variable "automatic_failover_enabled" {
  type        = bool
  default     = false
  description = "Enable automatic failover (requires cluster_size >= 2)."
}

variable "multi_az_enabled" {
  type        = bool
  default     = false
  description = "Enable Multi-AZ support."
}

# ---------------------------------------------------------------------------
# Maintenance
# ---------------------------------------------------------------------------
variable "apply_immediately" {
  type        = bool
  default     = true
  description = "Apply changes immediately rather than waiting for the maintenance window."
}

variable "maintenance_window" {
  type        = string
  default     = "sun:03:00-sun:04:00"
  description = "Weekly maintenance window (ddd:hh24:mi-ddd:hh24:mi)."
}

# ---------------------------------------------------------------------------
# Security group
# ---------------------------------------------------------------------------
variable "allowed_cidr_blocks" {
  type        = list(string)
  default     = []
  description = "Keep empty — use additional_security_group_rules instead to avoid the cloudposse merge() bug."
}

variable "additional_security_group_rules" {
  type        = list(any)
  default     = []
  description = "Extra security group rules passed to cloudposse/security-group/aws."
}

# ---------------------------------------------------------------------------
# Parameters
# ---------------------------------------------------------------------------
variable "parameter" {
  type = list(object({
    name  = string
    value = string
  }))
  default     = []
  description = "Redis parameter group parameters."
}

# ---------------------------------------------------------------------------
# Secrets Manager integration
# ---------------------------------------------------------------------------
variable "redis_secret_enabled" {
  type        = bool
  default     = true
  description = "When true, generate a random auth token and store CACHE_HOST + CACHE_PASSWORD in Secrets Manager."
}

variable "redis_secret_recovery_window_in_days" {
  type        = number
  default     = 0
  description = "Recovery window for the Secrets Manager secret. 0 = immediate deletion."
}
