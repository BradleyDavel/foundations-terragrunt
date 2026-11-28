variable "api_id" {
  description = "Component name combined with naming_context. Upstream: api_id."
  type        = string
  default     = null
}

variable "iam" {
  description = "IAM bindings for the API in {ROLE => [MEMBERS]} format."
  type        = map(list(string))
  default     = null
}

variable "labels" {
  description = "Map of labels."
  type        = map(string)
  default     = null
}

variable "project_id" {
  description = "Project identifier."
  type        = string
}

variable "region" {
  description = "Region."
  type        = string
}

variable "service_account_create" {
  description = "Flag indicating whether a service account needs to be created."
  type        = bool
  default     = false
}

variable "service_account_email" {
  description = "Service account for creating API configs."
  type        = string
  default     = null
}

variable "spec" {
  description = "String with the contents of the OpenAPI spec."
  type        = string
}

variable "naming_context" {
  description = "Cloud Posse naming context. Native context inputs remain available separately. Set enabled=false to skip this module."
  type        = any
  default     = {}
  nullable    = false
}
