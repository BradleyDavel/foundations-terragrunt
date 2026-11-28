locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-site-to-site-vpn"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  name                                                = "vpn-tunnel"
  vpc_id                                              = dependency.vpc.outputs.vpc_id
  transit_gateway_enabled                             = true # false=VGW
  customer_gateway_bgp_asn                            = 65000
  customer_gateway_ip_address                         = null
  vpn_gateway_amazon_side_asn                         = null
  vpn_connection_static_routes_only                   = false
  vpn_connection_local_ipv4_network_cidr              = "0.0.0.0/0"
  vpn_connection_remote_ipv4_network_cidr             = "0.0.0.0/0"
  vpn_connection_log_retention_in_days                = 30
  vpn_connection_tunnel1_dpd_timeout_action           = "clear"
  vpn_connection_tunnel1_inside_cidr                  = null
  vpn_connection_tunnel1_preshared_key                = ""
  vpn_connection_tunnel1_startup_action               = "add"
  vpn_connection_tunnel1_cloudwatch_log_enabled       = false
  vpn_connection_tunnel1_cloudwatch_log_output_format = "json"
  vpn_connection_tunnel2_dpd_timeout_action           = "clear"
  vpn_connection_tunnel2_inside_cidr                  = null
  vpn_connection_tunnel2_preshared_key                = ""
  vpn_connection_tunnel2_startup_action               = "add"
  vpn_connection_tunnel2_cloudwatch_log_enabled       = false
  vpn_connection_tunnel2_cloudwatch_log_output_format = "json"
  preshared_key_enabled                               = true
  ssm_enabled                                         = false
  ssm_path_prefix                                     = ""
  route_table_ids                                     = []
  vpn_connection_tunnel1_ike_versions                 = []
  vpn_connection_tunnel1_phase1_encryption_algorithms = []
  vpn_connection_tunnel1_phase2_encryption_algorithms = []
  vpn_connection_tunnel1_phase1_integrity_algorithms  = []
  vpn_connection_tunnel1_phase2_integrity_algorithms  = []
  vpn_connection_tunnel1_phase1_dh_group_numbers      = []
  vpn_connection_tunnel1_phase2_dh_group_numbers      = []
  vpn_connection_tunnel2_ike_versions                 = []
  vpn_connection_tunnel2_phase1_encryption_algorithms = []
  vpn_connection_tunnel2_phase2_encryption_algorithms = []
  vpn_connection_tunnel2_phase1_integrity_algorithms  = []
  vpn_connection_tunnel2_phase2_integrity_algorithms  = []
  vpn_connection_tunnel2_phase1_dh_group_numbers      = []
  vpn_connection_tunnel2_phase2_dh_group_numbers      = []
  transit_gateway_routes                              = {}
  existing_transit_gateway_id                         = null
  transit_gateway_route_table_id                      = null
}



