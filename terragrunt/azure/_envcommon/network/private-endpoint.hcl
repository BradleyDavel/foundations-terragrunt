locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-private-endpoint"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location                       = local.region_vars.locals.azure_region
  network_interface_name         = "<network-interface-name>"
  private_connection_resource_id = "<target-resource-id>"
  resource_group_name            = "<resource-group-name>"
  subnet_resource_id             = "<subnet-resource-id>"
  name                           = "endpoint"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # application_security_group_association_ids = []
  # enable_telemetry = true
  # ip_configurations = {}
  # lock = null
  # private_dns_zone_group_name = null
  # private_dns_zone_resource_ids = []
  # private_service_connection_name = null
  # role_assignments = {}
  # subresource_names = null
  # tags = null
  # context = {}
}
