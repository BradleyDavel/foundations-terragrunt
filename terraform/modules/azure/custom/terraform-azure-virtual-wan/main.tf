module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 46
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source              = "./upstream"
  count               = module.label.enabled ? 1 : 0
  name                = module.label.id
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = module.label.tags
  hub_address_prefix  = var.hub_address_prefix
  connections         = var.connections
}
