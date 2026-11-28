locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-cost-anomaly-alert"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  display_name    = "Cost anomaly"
  email_addresses = ["<alert-email>"]
  email_subject   = "Cost anomaly detected"
  name            = "cost-anomaly"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # message = null
  # context = {}
}
