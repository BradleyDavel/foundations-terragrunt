# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-vcn/tree/v4.0.0
# Commit: 29f2a4d641428896b482d4c6d06a81627a925af4
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.vcn_name, try(var.naming_context.name, null), "vcn")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                               = "../upstream/terraform-oci-vcn"
  count                                = module.label.enabled ? 1 : 0
  region                               = var.region
  compartment_id                       = var.compartment_id
  label_prefix                         = var.label_prefix
  freeform_tags                        = module.label.tags
  defined_tags                         = var.defined_tags
  create_internet_gateway              = var.create_internet_gateway
  create_nat_gateway                   = var.create_nat_gateway
  create_service_gateway               = var.create_service_gateway
  enable_ipv6                          = var.enable_ipv6
  vcn_is_oracle_gua_allocation_enabled = var.vcn_is_oracle_gua_allocation_enabled
  vcn_ipv6private_cidr_blocks          = var.vcn_ipv6private_cidr_blocks
  vcn_byoipv6cidr_details              = var.vcn_byoipv6cidr_details
  lockdown_default_seclist             = var.lockdown_default_seclist
  nat_gateway_public_ip_id             = var.nat_gateway_public_ip_id
  vcn_cidrs                            = var.vcn_cidrs
  vcn_dns_label                        = var.vcn_dns_label
  vcn_name                             = module.label.id
  internet_gateway_display_name        = var.internet_gateway_display_name
  local_peering_gateways               = var.local_peering_gateways
  nat_gateway_display_name             = var.nat_gateway_display_name
  service_gateway_display_name         = var.service_gateway_display_name
  internet_gateway_route_rules         = var.internet_gateway_route_rules
  nat_gateway_route_rules              = var.nat_gateway_route_rules
  attached_drg_id                      = var.attached_drg_id
  subnets                              = var.subnets
  tenancy_id                           = var.tenancy_id
  enable_vcn_logging                   = var.enable_vcn_logging
  log_retention_duration               = var.log_retention_duration
}
