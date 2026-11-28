locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-virtual-network"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "vnet"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # address_space = null
  # bgp_community = null
  # ddos_protection_plan = null
  # diagnostic_settings = {}
  # dns_servers = null
  # enable_telemetry = true
  # enable_vm_protection = false
  # encryption = null
  # extended_location = null
  # flow_timeout_in_minutes = null
  # ignore_body_changes = {}
  # ipam_pools = null
  # lock = null
  # peerings = {}
  # retry = {}
  # role_assignments = {}
  # subnets = {}
  # tags = null
  # timeouts = {}
  # context = {}
}
