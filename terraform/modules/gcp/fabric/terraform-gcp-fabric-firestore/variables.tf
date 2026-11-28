variable "backup_schedule" {
  description = "Backup schedule."
  type = object({
    retention         = string
    daily_recurrence  = optional(bool, false)
    weekly_recurrence = optional(string)
  })
  default = null
}

variable "database" {
  description = "Database attributes. Set name to null to generate a name from naming_context; explicit names remain literal."
  type = object({
    app_engine_integration_mode       = optional(string)
    concurrency_mode                  = optional(string)
    deletion_policy                   = optional(string)
    delete_protection_state           = optional(string)
    kms_key_name                      = optional(string)
    location_id                       = optional(string)
    name                              = string
    point_in_time_recovery_enablement = optional(string)
    type                              = optional(string)
  })
}

variable "database_create" {
  description = "Flag indicating whether the database should be created of not."
  type        = string
  default     = true
}

variable "documents" {
  description = "Documents."
  type = map(object({
    collection  = string
    document_id = string
    fields      = any
  }))
  default  = {}
  nullable = false
}

variable "fields" {
  description = "Fields."
  type = map(object({
    collection = string
    field      = string
    indexes = optional(list(object({
      query_scope  = optional(string)
      order        = optional(string)
      array_config = optional(string)
    })))
    ttl_config = optional(bool, false)
  }))
  default  = {}
  nullable = false
}

variable "indexes" {
  description = "Indexes."
  type = map(object({
    api_scope  = optional(string)
    collection = string
    fields = list(object({
      field_path   = optional(string)
      order        = optional(string)
      array_config = optional(string)
      vector_config = optional(object({
        dimension = optional(number)
        flat      = optional(bool)
      }))
    }))
    query_scope = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "project_id" {
  description = "Project id."
  type        = string
}

variable "naming_context" {
  description = "Cloud Posse naming context. Native context inputs remain available separately. Set enabled=false to skip this module."
  type        = any
  default     = {}
  nullable    = false
}
