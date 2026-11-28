variable "name" {
  type = string
}

variable "amount" {
  type = number
}

variable "start_date" {
  type        = string
  description = "Budget start date in RFC3339 format."
}

variable "end_date" {
  type    = string
  default = null
}

variable "notifications" {
  type = map(object({ threshold = number, contact_emails = optional(list(string), []), contact_groups = optional(list(string), []), threshold_type = optional(string, "Actual") }))
}

