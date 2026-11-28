variable "name" {
  type = string
}

variable "key_vault_id" {
  type = string
}

variable "issuer_name" {
  type        = string
  description = "Configured Key Vault issuer name, or Self for a self-signed certificate."
}

variable "subject" {
  type = string
}

variable "dns_names" {
  type = list(string)
}

variable "validity_in_months" {
  type    = number
  default = 12
}

variable "tags" {
  type    = map(string)
  default = {}
}

