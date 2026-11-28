module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  id_length_limit = 256
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source          = "./upstream"
  count           = module.label.enabled ? 1 : 0
  name            = module.label.id
  display_name    = var.display_name
  email_addresses = var.email_addresses
  email_subject   = var.email_subject
  message         = var.message
}
