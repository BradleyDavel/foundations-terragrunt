module "label" {
  source          = "../../custom/terraform-azure-label"
  context         = var.context
  name            = var.domain_name
  tags            = coalesce(var.tags, {})
  id_length_limit = 63
  delimiter       = "-"
  include_tenant  = false
}

module "resource" {
  source                               = "./upstream"
  count                                = module.label.enabled ? 1 : 0
  domain_name                          = var.domain_name
  parent_id                            = var.parent_id
  a_records                            = var.a_records
  aaaa_records                         = var.aaaa_records
  cname_records                        = var.cname_records
  enable_telemetry                     = var.enable_telemetry
  location                             = var.location
  lock                                 = var.lock
  mx_records                           = var.mx_records
  ptr_records                          = var.ptr_records
  retry                                = var.retry
  role_assignment_name_use_random_uuid = var.role_assignment_name_use_random_uuid
  role_assignments                     = var.role_assignments
  soa_record                           = var.soa_record
  srv_records                          = var.srv_records
  tags                                 = module.label.tags
  timeouts                             = var.timeouts
  txt_records                          = var.txt_records
  virtual_network_links                = var.virtual_network_links
}
