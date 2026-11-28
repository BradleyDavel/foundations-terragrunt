locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-cloud-nat"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  region     = local.region_vars.locals.gcp_region
  router     = "<router-name>"
  name       = "cloud-nat"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # icmp_idle_timeout_sec = "30"
  # min_ports_per_vm = null
  # max_ports_per_vm = null
  # nat_ips = []
  # drain_nat_ips = []
  # network = ""
  # create_router = false
  # router_asn = "64514"
  # router_keepalive_interval = "20"
  # source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
  # tcp_established_idle_timeout_sec = "1200"
  # tcp_transitory_idle_timeout_sec = "30"
  # tcp_time_wait_timeout_sec = "120"
  # udp_idle_timeout_sec = "30"
  # subnetworks = []
  # log_config_enable = false
  # log_config_filter = "ALL"
  # enable_dynamic_port_allocation = false
  # enable_endpoint_independent_mapping = false
  # rules = []
  # naming_context = {}
}
