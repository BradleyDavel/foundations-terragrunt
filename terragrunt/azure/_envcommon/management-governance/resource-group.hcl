locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-resource-group"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location = local.region_vars.locals.azure_region
  name     = "rg"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # enable_telemetry = true
  # ignore_tag_changes = false
  # lock = null
  # managed_by = null
  # retry = {}
  # role_assignments = {}
  # tags = null
  # timeouts = {}
  # context = {}
}
