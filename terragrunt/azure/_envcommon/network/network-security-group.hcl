locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-network-security-group"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "nsg"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # security_rules = {}
  # diagnostic_settings = {}
  # enable_telemetry = true
  # ignore_body_changes = {}
  # lock = null
  # resource_types = {}
  # retry = null
  # role_assignments = {}
  # tags = null
  # timeouts = null
  # context = {}
}
