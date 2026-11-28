locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/custom/terraform-gcp-cross-cloud-interconnect"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id        = local.project_vars.locals.gcp_project_id
  region            = local.region_vars.locals.gcp_region
  remote_profile    = "<remote-transport-profile-resource-url>"
  network           = "<vpc-network-resource-url>"
  remote_account_id = "<remote-cloud-account-id>"
  bandwidth         = "<supported-bandwidth-enum>"
  advertised_routes = ["<advertised-cidr>"]

  # Use an existing NCC hub instead of network for centralized transit and PSC routing.
  # hub = null
  # psc_routing_enabled = null
  # auto_accept = null
  # provided_activation_key = null
  # stack_type = "IPV4_ONLY"
  # deletion_policy = "DELETE"
  # description = null
  # name = "cross-cloud-interconnect"
  # labels = {}
  # naming_context = {} # Inherited from root.hcl.
}
