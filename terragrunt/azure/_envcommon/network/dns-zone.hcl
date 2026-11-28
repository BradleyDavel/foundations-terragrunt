locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-dns-zone"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  name                = "<public-domain>"
  resource_group_name = "<resource-group-name>"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # a_records = {}
  # aaaa_records = {}
  # caa_records = {}
  # cname_records = {}
  # enable_telemetry = true
  # mx_records = {}
  # ns_records = {}
  # ptr_records = {}
  # srv_records = {}
  # tags = null
  # txt_records = {}
  # context = {}
}
