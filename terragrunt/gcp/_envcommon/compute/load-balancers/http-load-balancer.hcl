locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-http-load-balancer"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project = local.project_vars.locals.gcp_project_id
  backends = {
    app = {
      protocol     = "HTTP"
      port_name    = "http"
      log_config   = { enable = true, sample_rate = 1.0 }
      groups       = [{ group = "<instance-group-self-link>" }]
      health_check = { request_path = "/", port = 80 }
    }
  }
  name = "http-load-balancer"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # create_address = true
  # address = null
  # enable_ipv6 = false
  # create_ipv6_address = false
  # ipv6_address = null
  # firewall_networks = ["default"]
  # firewall_projects = ["default"]
  # target_tags = []
  # target_service_accounts = []
  # create_url_map = true
  # url_map = null
  # http_forward = true
  # ssl = false
  # create_ssl_certificate = false
  # ssl_certificates = []
  # private_key = null
  # certificate = null
  # managed_ssl_certificate_domains = []
  # certificate_map = null
  # ssl_policy = null
  # quic = null
  # edge_security_policy = null
  # security_policy = null
  # https_redirect = false
  # random_certificate_suffix = false
  # labels = {}
  # load_balancing_scheme = "EXTERNAL"
  # network = "default"
  # server_tls_policy = null
  # http_port = 80
  # https_port = 443
  # http_keep_alive_timeout_sec = null
  # naming_context = {}
}
