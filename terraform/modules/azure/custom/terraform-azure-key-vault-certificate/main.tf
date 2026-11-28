module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 127
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source             = "./upstream"
  count              = module.label.enabled ? 1 : 0
  name               = module.label.id
  key_vault_id       = var.key_vault_id
  issuer_name        = var.issuer_name
  subject            = var.subject
  dns_names          = var.dns_names
  validity_in_months = var.validity_in_months
  tags               = module.label.tags
}
