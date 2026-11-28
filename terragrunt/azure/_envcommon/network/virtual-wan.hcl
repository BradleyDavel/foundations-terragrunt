locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-virtual-wan"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  resource_group_name = "<resource-group-name>"
  location            = local.region_vars.locals.azure_region
  hub_address_prefix  = "<hub-cidr>"
  name                = "virtual-wan"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # tags = {}
  # connections = {}
  # context = {}
}
