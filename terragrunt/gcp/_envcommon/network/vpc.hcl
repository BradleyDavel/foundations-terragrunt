locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-network"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  subnets = [{
    subnet_name   = "<subnet-name>"
    subnet_ip     = "<subnet-cidr>"
    subnet_region = local.region_vars.locals.gcp_region
  }]
  network_name = "network"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # routing_mode = "GLOBAL"
  # shared_vpc_host = false
  # subnets_region = null
  # secondary_ranges = {}
  # routes = []
  # firewall_rules = []
  # delete_default_internet_gateway_routes = false
  # description = ""
  # auto_create_subnetworks = false
  # mtu = 0
  # ingress_rules = []
  # egress_rules = []
  # enable_ipv6_ula = false
  # internal_ipv6_range = null
  # network_firewall_policy_enforcement_order = null
  # network_profile = null
  # bgp_always_compare_med = false
  # bgp_best_path_selection_mode = "LEGACY"
  # bgp_inter_region_cost = null
  # private_service_access_config = {
  #     enable_private_services_connection = false
  #     address_name                       = "private-ip-address"
  #     prefix_length                      = 16
  #   }
  # naming_context = {}
}
