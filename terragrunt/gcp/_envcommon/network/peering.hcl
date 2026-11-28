locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-network-peering"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  local_network = "<local-network-self-link>"
  peer_network  = "<peer-network-self-link>"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # prefix = "network-peering"
  # export_peer_custom_routes = false
  # export_local_custom_routes = false
  # export_peer_subnet_routes_with_public_ip = false
  # export_local_subnet_routes_with_public_ip = true
  # module_depends_on = []
  # stack_type = "IPV4_ONLY"
  # naming_context = {}
}
