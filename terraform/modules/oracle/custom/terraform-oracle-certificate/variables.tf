variable "compartment_id" {
  type = string
}
variable "current_version_number" {
  type    = string
  default = null
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "description" {
  type    = string
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "name" {
  type    = string
  default = null
}
variable "certificate_config" {
  type = list(object({
    cert_chain_pem                  = optional(string),
    certificate_pem                 = optional(string),
    certificate_profile_type        = optional(string),
    config_type                     = string,
    csr_pem                         = optional(string),
    issuer_certificate_authority_id = optional(string),
    key_algorithm                   = optional(string),
    private_key_pem                 = optional(string),
    private_key_pem_passphrase      = optional(string),
    signature_algorithm             = optional(string),
    stage                           = optional(string),
    version_name                    = optional(string),
    subject = optional(list(object({
      common_name                  = string,
      country                      = optional(string),
      distinguished_name_qualifier = optional(string),
      domain_component             = optional(string),
      generation_qualifier         = optional(string),
      given_name                   = optional(string),
      initials                     = optional(string),
      locality_name                = optional(string),
      organization                 = optional(string),
      organizational_unit          = optional(string),
      pseudonym                    = optional(string),
      serial_number                = optional(string),
      state_or_province_name       = optional(string),
      street                       = optional(string),
      surname                      = optional(string),
      title                        = optional(string),
      user_id                      = optional(string)
    })), []),
    subject_alternative_names = optional(list(object({
      type  = string,
      value = string
    })), []),
    validity = optional(list(object({
      time_of_validity_not_after  = string,
      time_of_validity_not_before = optional(string)
    })), [])
  }))
  sensitive = true
}
variable "certificate_rules" {
  type = list(object({
    advance_renewal_period = string,
    renewal_interval       = string,
    rule_type              = string
  }))
  default = []
}
variable "timeouts" {
  type = object({
    create = optional(string),
    delete = optional(string),
    update = optional(string)
  })
  default = null
}
variable "naming_context" {
  description = "Cloud Posse naming context. Set enabled=false to skip resources. Native collection keys and explicit names stay literal."
  type        = any
  default     = {}
  nullable    = false
}
