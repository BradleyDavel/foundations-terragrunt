locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-vpn-gateway"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  resource_group_name = "<resource-group-name>"
  location            = local.region_vars.locals.azure_region
  virtual_hub_id      = "<virtual-hub-resource-id>"
  virtual_wan_id      = "<virtual-wan-resource-id>"
  name                = "vpn-gateway"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # tags = {}
  # scale_unit = 1
  # sites = {}
  # shared_keys = {}
  # routing = null
  # context = {}
}
