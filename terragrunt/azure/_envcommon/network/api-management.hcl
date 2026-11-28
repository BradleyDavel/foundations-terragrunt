locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-api-management"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  publisher_email     = "<publisher-email>"
  resource_group_name = "<resource-group-name>"
  name                = "api-management"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # additional_location = []
  # api_version_sets = {}
  # apis = {}
  # backends = {}
  # certificate = []
  # client_certificate_enabled = false
  # delegation = null
  # diagnostic_settings = {}
  # enable_telemetry = true
  # gateway_disabled = false
  # hostname_configuration = null
  # lock = null
  # managed_identities = {}
  # min_api_version = null
  # named_values = {}
  # notification_sender_email = null
  # policy = null
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # products = {}
  # protocols = null
  # public_ip_address_id = null
  # public_network_access_enabled = true
  # publisher_name = "Apim Example Publisher"
  # role_assignments = {}
  # security = null
  # sign_in = null
  # sign_up = null
  # sku_name = "Developer_1"
  # subscriptions = {}
  # tags = null
  # tenant_access = null
  # virtual_network_subnet_id = null
  # virtual_network_type = "None"
  # zones = null
  # context = {}
}
