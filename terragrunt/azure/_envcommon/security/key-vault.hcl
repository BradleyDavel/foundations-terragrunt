locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-key-vault"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  tenant_id = local.subscription_vars.locals.azure_tenant_id
  name      = "vault"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # contacts = {}
  # diagnostic_settings = {}
  # enable_telemetry = true
  # enabled_for_deployment = false
  # enabled_for_disk_encryption = false
  # enabled_for_template_deployment = false
  # ignore_body_changes = {}
  # keys = {}
  # legacy_access_policies = {}
  # legacy_access_policies_enabled = false
  # lock = null
  # network_acls = {}
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # public_network_access_enabled = true
  # purge_protection_enabled = true
  # resource_types = {}
  # retry = null
  # role_assignments = {}
  # secrets = {}
  # secrets_value = {}
  # secrets_value_wo = null
  # secrets_value_wo_version = null
  # sku_name = "premium"
  # soft_delete_retention_days = null
  # tags = null
  # timeouts = null
  # wait_for_rbac_before_contact_operations = {}
  # wait_for_rbac_before_key_operations = {}
  # wait_for_rbac_before_secret_operations = {}
  # context = {}
}
