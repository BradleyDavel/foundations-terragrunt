locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-front-door"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "frontdoor"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # cdn_endpoint_custom_domains = {}
  # cdn_endpoints = {}
  # diagnostic_settings = {}
  # enable_telemetry = true
  # front_door_custom_domains = {}
  # front_door_endpoints = {}
  # front_door_firewall_policies = {}
  # front_door_origin_groups = {}
  # front_door_origins = {}
  # front_door_routes = {}
  # front_door_rule_sets = []
  # front_door_rules = {}
  # front_door_secrets = {}
  # front_door_security_policies = {}
  # lock = null
  # managed_identities = {}
  # metric_alerts = {}
  # response_timeout_seconds = 120
  # role_assignments = {}
  # sku = "Standard_AzureFrontDoor"
  # tags = null
  # context = {}
}
