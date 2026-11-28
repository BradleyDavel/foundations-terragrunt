module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = coalesce(var.tags, {})
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source              = "./upstream"
  count               = module.label.enabled ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group_name
  a_records           = var.a_records
  aaaa_records        = var.aaaa_records
  caa_records         = var.caa_records
  cname_records       = var.cname_records
  enable_telemetry    = var.enable_telemetry
  mx_records          = var.mx_records
  ns_records          = var.ns_records
  ptr_records         = var.ptr_records
  srv_records         = var.srv_records
  tags                = module.label.tags
  txt_records         = var.txt_records
}
