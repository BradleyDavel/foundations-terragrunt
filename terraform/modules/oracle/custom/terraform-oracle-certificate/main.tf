# Native provider resource: https://registry.terraform.io/providers/oracle/oci/latest/docs/resources/certificates_management_certificate
module "label" {
  source          = "../terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "certificate")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

resource "oci_certificates_management_certificate" "this" {
  count                  = module.label.enabled ? 1 : 0
  compartment_id         = var.compartment_id
  current_version_number = var.current_version_number
  defined_tags           = var.defined_tags
  description            = var.description
  freeform_tags          = module.label.tags
  name                   = module.label.id
  dynamic "certificate_config" {
    for_each = var.certificate_config
    content {
      cert_chain_pem                  = certificate_config.value.cert_chain_pem
      certificate_pem                 = certificate_config.value.certificate_pem
      certificate_profile_type        = certificate_config.value.certificate_profile_type
      config_type                     = certificate_config.value.config_type
      csr_pem                         = certificate_config.value.csr_pem
      issuer_certificate_authority_id = certificate_config.value.issuer_certificate_authority_id
      key_algorithm                   = certificate_config.value.key_algorithm
      private_key_pem                 = certificate_config.value.private_key_pem
      private_key_pem_passphrase      = certificate_config.value.private_key_pem_passphrase
      signature_algorithm             = certificate_config.value.signature_algorithm
      stage                           = certificate_config.value.stage
      version_name                    = certificate_config.value.version_name
      dynamic "subject" {
        for_each = certificate_config.value.subject
        content {
          common_name                  = subject.value.common_name
          country                      = subject.value.country
          distinguished_name_qualifier = subject.value.distinguished_name_qualifier
          domain_component             = subject.value.domain_component
          generation_qualifier         = subject.value.generation_qualifier
          given_name                   = subject.value.given_name
          initials                     = subject.value.initials
          locality_name                = subject.value.locality_name
          organization                 = subject.value.organization
          organizational_unit          = subject.value.organizational_unit
          pseudonym                    = subject.value.pseudonym
          serial_number                = subject.value.serial_number
          state_or_province_name       = subject.value.state_or_province_name
          street                       = subject.value.street
          surname                      = subject.value.surname
          title                        = subject.value.title
          user_id                      = subject.value.user_id
        }
      }
      dynamic "subject_alternative_names" {
        for_each = certificate_config.value.subject_alternative_names
        content {
          type  = subject_alternative_names.value.type
          value = subject_alternative_names.value.value
        }
      }
      dynamic "validity" {
        for_each = certificate_config.value.validity
        content {
          time_of_validity_not_after  = validity.value.time_of_validity_not_after
          time_of_validity_not_before = validity.value.time_of_validity_not_before
        }
      }
    }
  }
  dynamic "certificate_rules" {
    for_each = var.certificate_rules
    content {
      advance_renewal_period = certificate_rules.value.advance_renewal_period
      renewal_interval       = certificate_rules.value.renewal_interval
      rule_type              = certificate_rules.value.rule_type
    }
  }
  dynamic "timeouts" {
    for_each = var.timeouts == null ? [] : [var.timeouts]
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}
