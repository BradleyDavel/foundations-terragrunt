locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-container-registry"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "registry"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # cache_rules = {}
  # credential_sets = {}
  # resource_types = {}
  # retry = null
  # timeouts = null
  # admin_enabled = false
  # anonymous_pull_enabled = false
  # azuread_authentication_as_arm_policy_enabled = true
  # data_endpoint_enabled = false
  # export_policy_enabled = true
  # georeplications = []
  # network_rule_bypass_for_tasks_enabled = false
  # network_rule_bypass_option = "None"
  # network_rule_set = null
  # public_network_access_enabled = true
  # quarantine_policy_enabled = false
  # retention_policy_in_days = 7
  # role_assignment_mode = "LegacyRegistryPermissions"
  # scope_maps = {}
  # sku = "Premium"
  # zone_redundancy_enabled = true
  # customer_managed_key = null
  # diagnostic_settings = {}
  # enable_telemetry = true
  # enable_trust_policy = false
  # lock = null
  # managed_identities = {}
  # private_endpoints = {}
  # private_endpoints_inherit_lock = true
  # private_endpoints_manage_dns_zone_group = true
  # role_assignments = {}
  # tags = null
  # context = {}
}
