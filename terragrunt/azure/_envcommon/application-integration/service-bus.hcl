locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-service-bus"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "service-bus"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # customer_managed_key = null
  # infrastructure_encryption_enabled = true
  # diagnostic_settings = {}
  # lock = null
  # managed_identities = {}
  # network_rule_config = {
  # cidr_or_ip_rules         = []
  # network_rules            = []
  # default_action           = "Allow"
  # trusted_services_allowed = false
  # }
  # public_network_access_enabled = true
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # queues = {}
  # role_assignments = {}
  # tags = null
  # enable_telemetry = true
  # authorization_rules = {}
  # capacity = null
  # local_auth_enabled = true
  # minimum_tls_version = "1.2"
  # premium_messaging_partitions = null
  # sku = "Premium"
  # timeouts = null
  # topics = {}
  # context = {}
}
