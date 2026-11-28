# terragrunt/_envcommon/network/tgw.hcl

locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-transit-gateway"

  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
}

inputs = {
  name = "tgw"

  # --- RAM sharing (off for now, can enable later) ---
  ram_resource_share_enabled = false
  ram_principals             = []
  allow_external_principals  = false

  # --- Global TGW behaviour ---
  auto_accept_shared_attachments  = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"

  security_group_referencing_support_enabled = false
  dns_support                                = "enable"
  vpn_ecmp_support                           = "enable"

  # --- Defaults for VPC attachments created elsewhere ---
  vpc_attachment_appliance_mode_support = "disable"
  vpc_attachment_dns_support            = "enable"
  vpc_attachment_ipv6_support           = "disable"

  # --- What this module actually creates ---
  create_transit_gateway                                         = true
  create_transit_gateway_route_table                             = true
  create_transit_gateway_vpc_attachment                          = false # attachments done in VPC modules
  create_transit_gateway_route_table_association_and_propagation = false

  route_keys_enabled          = false
  transit_gateway_cidr_blocks = null
  transit_gateway_description = "Core TGW for shared + product VPCs"
  route_timeouts              = {}
}
