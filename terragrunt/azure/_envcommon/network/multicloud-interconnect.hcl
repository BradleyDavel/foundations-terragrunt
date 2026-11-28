locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-multicloud-interconnect"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  parent_id          = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  location           = local.region_vars.locals.azure_region
  peering_location   = "<remote-cloud-region>"
  partner_account_id = "<remote-cloud-account-id>"

  # Azure's initial preview supports AWS, East US and 1 Gbps; verify current region mappings.
  # activation_key = null # Use instead of partner_account_id to accept a peer request.
  # bandwidth_in_mbps = 1000
  # service_provider_name = "AWS"
  # name = "multicloud-interconnect"
  # tags = {}
  # context = {} # Inherited from root.hcl.
}
