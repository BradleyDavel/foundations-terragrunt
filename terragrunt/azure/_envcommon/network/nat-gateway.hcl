locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-nat-gateway"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "nat"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # diagnostic_settings = {}
  # enable_telemetry = true
  # idle_timeout_in_minutes = 4
  # lock = null
  # public_ip_configuration = {}
  # public_ip_prefix_resource_ids = []
  # public_ip_prefix_v6_resource_ids = []
  # public_ip_resource_ids = []
  # public_ip_v6_resource_ids = []
  # public_ips = {}
  # role_assignments = {}
  # sku_name = "StandardV2"
  # tags = null
  # timeouts = null
  # zones = null
  # context = {}
}
