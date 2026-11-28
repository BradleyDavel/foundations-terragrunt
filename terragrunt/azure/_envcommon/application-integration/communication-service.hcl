locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-communication-service"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  resource_group_name = "<resource-group-name>"
  data_location       = "<data-geography>"
  name                = "communication"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # email_domain_id = null
  # tags = {}
  # context = {}
}
