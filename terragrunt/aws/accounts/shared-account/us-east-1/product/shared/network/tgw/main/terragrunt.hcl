include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/tgw.hcl"
  expose = true
}

locals {
  preprod_account    = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/accounts/preprod-account/account.hcl")
  production_account = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/accounts/production-account/account.hcl")
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  name                                                           = "tgw"
  create_transit_gateway                                         = true
  create_transit_gateway_route_table                             = false
  create_transit_gateway_vpc_attachment                          = false
  create_transit_gateway_route_table_association_and_propagation = false
  default_route_table_association                                = "enable"
  default_route_table_propagation                                = "enable"
  auto_accept_shared_attachments                                 = "enable"
  ram_resource_share_enabled                                     = true
  ram_principals                                                 = [local.preprod_account.locals.aws_account_id, local.production_account.locals.aws_account_id]
  allow_external_principals                                      = false
}
