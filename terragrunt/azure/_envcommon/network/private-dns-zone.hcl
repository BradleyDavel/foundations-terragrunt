locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-private-dns-zone"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  domain_name = "<private-domain>"
  parent_id   = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # a_records = {}
  # aaaa_records = {}
  # cname_records = {}
  # enable_telemetry = true
  # location = null
  # lock = null
  # mx_records = {}
  # ptr_records = {}
  # retry = {}
  # role_assignment_name_use_random_uuid = true
  # role_assignments = {}
  # soa_record = null
  # srv_records = {}
  # tags = null
  # timeouts = {
  # dns_zones = {
  # create = "30m"
  # delete = "30m"
  # update = "30m"
  # read   = "5m"
  # }
  # vnet_links = {
  # create = "30m"
  # delete = "30m"
  # update = "30m"
  # read   = "5m"
  # }
  # }
  # txt_records = {}
  # virtual_network_links = {}
  # context = {}
}
