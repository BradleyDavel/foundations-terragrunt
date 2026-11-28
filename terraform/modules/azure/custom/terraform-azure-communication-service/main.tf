module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = true
}

module "resource" {
  source              = "./upstream"
  count               = module.label.enabled ? 1 : 0
  name                = module.label.id
  resource_group_name = var.resource_group_name
  data_location       = var.data_location
  email_domain_id     = var.email_domain_id
  tags                = module.label.tags
}
