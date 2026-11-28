resource "azurerm_key_vault_certificate" "this" {
  name         = var.name
  key_vault_id = var.key_vault_id
  certificate_policy {
    issuer_parameters { name = var.issuer_name }
    key_properties {
      exportable = true
      key_size   = 2048
      key_type   = "RSA"
      reuse_key  = true
    }
    secret_properties { content_type = "application/x-pkcs12" }
    x509_certificate_properties {
      subject            = var.subject
      validity_in_months = var.validity_in_months
      key_usage          = ["digitalSignature", "keyEncipherment"]
      extended_key_usage = ["1.3.6.1.5.5.7.3.1"]
      subject_alternative_names { dns_names = var.dns_names }
    }
    lifetime_action {
      action { action_type = "AutoRenew" }
      trigger { days_before_expiry = 30 }
    }
  }
  tags = var.tags
}
