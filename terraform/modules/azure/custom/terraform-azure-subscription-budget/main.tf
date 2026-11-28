module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source        = "./upstream"
  count         = module.label.enabled ? 1 : 0
  name          = module.label.id
  amount        = var.amount
  start_date    = var.start_date
  end_date      = var.end_date
  notifications = var.notifications
}
