# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-vcn/tree/v4.0.0/modules/subnet
# Commit: 29f2a4d641428896b482d4c6d06a81627a925af4
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "subnet")
  freeform_tags   = coalesce(var.freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                     = "../upstream/terraform-oci-vcn/modules/subnet"
  count                      = module.label.enabled ? 1 : 0
  compartment_id             = var.compartment_id
  subnets                    = var.subnets
  enable_ipv6                = var.enable_ipv6
  vcn_id                     = var.vcn_id
  ig_route_id                = var.ig_route_id
  nat_route_id               = var.nat_route_id
  nat_ipv4_igw_ipv6_route_id = var.nat_ipv4_igw_ipv6_route_id
  defined_tags               = var.defined_tags
  freeform_tags              = module.label.tags
  tenancy_id                 = var.tenancy_id
}
