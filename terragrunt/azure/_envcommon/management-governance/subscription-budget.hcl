locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-subscription-budget"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  amount        = 100
  start_date    = "<YYYY-MM-01T00:00:00Z>"
  notifications = { actual = { threshold = 80, contact_emails = ["<alert-email>"] } }
  name          = "budget"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # end_date = null
  # context = {}
}
