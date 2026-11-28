locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-managed-identity"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  name                = "identity"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # enable_telemetry = true
  # federated_identity_credentials = {}
  # isolation_scope = null
  # lock = null
  # outbound_role_assignments = {}
  # tags = null
  # context = {}
}
