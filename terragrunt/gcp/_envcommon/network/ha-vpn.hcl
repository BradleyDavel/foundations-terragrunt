locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-ha-vpn"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  network    = "<network-name-or-self-link>"
  project_id = local.project_vars.locals.gcp_project_id
  region     = local.region_vars.locals.gcp_region
  name       = "ha-vpn"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # peer_external_gateway = null
  # peer_gcp_gateway = null
  # stack_type = "IPV4_ONLY"
  # interconnect_attachment = []
  # route_priority = 1000
  # router_advertise_config = null
  # router_asn = 64514
  # keepalive_interval = 20
  # router_name = ""
  # tunnels = {}
  # vpn_gateway_self_link = null
  # create_vpn_gateway = true
  # labels = {}
  # external_vpn_gateway_description = "Terraform managed external VPN gateway"
  # ipsec_secret_length = 8
  # naming_context = {}
}
