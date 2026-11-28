module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 80
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  routing             = var.routing
  source              = "./upstream"
  count               = module.label.enabled ? 1 : 0
  name                = module.label.id
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = module.label.tags
  virtual_hub_id      = var.virtual_hub_id
  virtual_wan_id      = var.virtual_wan_id
  scale_unit          = var.scale_unit
  sites               = var.sites
  shared_keys         = var.shared_keys
}
