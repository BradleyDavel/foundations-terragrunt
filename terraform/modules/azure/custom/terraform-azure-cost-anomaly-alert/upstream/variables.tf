variable "name" {
  type = string
}

variable "display_name" {
  type = string
}

variable "email_addresses" {
  type = list(string)
}

variable "email_subject" {
  type = string
}

variable "message" {
  type    = string
  default = null
}

