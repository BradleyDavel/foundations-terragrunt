locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-managed-redis"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  sku_name  = "<sku-name>"
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "managed-redis"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # access_policy_assignments = {}
  # customer_managed_key_encryption = null
  # high_availability = null
  # zones = []
  # managed_identities = {}
  # clustering_policy = "EnterpriseCluster"
  # enable_non_ssl_port = false
  # eviction_policy = "AllKeysLRU"
  # minimum_tls_version = "1.2"
  # public_network_access = "Disabled"
  # redis_modules = []
  # timeouts = null
  # enable_telemetry = true
  # lock = null
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # role_assignments = {}
  # tags = null
  # context = {}
}
