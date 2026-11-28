locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-application-gateway"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  location  = local.region_vars.locals.azure_region
  name      = "application-gateway"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # authentication_certificates = null
  # autoscale_configuration = null
  # backend_address_pools = null
  # backend_http_settings_collection = null
  # backend_settings_collection = null
  # custom_error_configurations = null
  # enable_fips = null
  # enable_http2 = null
  # entra_jwt_validation_configs = null
  # firewall_policy = null
  # force_firewall_policy_association = null
  # frontend_ip_configurations = null
  # frontend_ports = null
  # gateway_ip_configurations = null
  # global_configuration = null
  # http_listeners = null
  # listeners = null
  # load_distribution_policies = null
  # private_link_configurations = null
  # probes = null
  # redirect_configurations = null
  # request_routing_rules = null
  # rewrite_rule_sets = null
  # routing_rules = null
  # sku = null
  # ssl_certificates = null
  # ssl_policy = null
  # ssl_profiles = null
  # trusted_client_certificates = null
  # trusted_root_certificates = null
  # url_path_maps = null
  # web_application_firewall_configuration = null
  # zones = null
  # ignore_body_changes = {}
  # resource_types = {}
  # retry = null
  # timeouts = null
  # public_ip_addresses = {}
  # customer_managed_key = null
  # diagnostic_settings = {}
  # enable_telemetry = true
  # lock = null
  # managed_identities = {}
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # role_assignments = {}
  # tags = null
  # context = {}
}
