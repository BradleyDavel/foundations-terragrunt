# Upstream: https://github.com/terraform-google-modules/terraform-google-cloud-nat/tree/v7.1.0
# Commit: 4527cee64841eb2fb7a9f568311586210af43f6c
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "cloud-nat")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                              = "../upstream/terraform-google-cloud-nat"
  count                               = module.label.enabled ? 1 : 0
  project_id                          = var.project_id
  region                              = var.region
  icmp_idle_timeout_sec               = var.icmp_idle_timeout_sec
  min_ports_per_vm                    = var.min_ports_per_vm
  max_ports_per_vm                    = var.max_ports_per_vm
  name                                = module.label.id
  nat_ips                             = var.nat_ips
  drain_nat_ips                       = var.drain_nat_ips
  network                             = var.network
  create_router                       = var.create_router
  router                              = var.router
  router_asn                          = var.router_asn
  router_keepalive_interval           = var.router_keepalive_interval
  source_subnetwork_ip_ranges_to_nat  = var.source_subnetwork_ip_ranges_to_nat
  tcp_established_idle_timeout_sec    = var.tcp_established_idle_timeout_sec
  tcp_transitory_idle_timeout_sec     = var.tcp_transitory_idle_timeout_sec
  tcp_time_wait_timeout_sec           = var.tcp_time_wait_timeout_sec
  udp_idle_timeout_sec                = var.udp_idle_timeout_sec
  subnetworks                         = var.subnetworks
  log_config_enable                   = var.log_config_enable
  log_config_filter                   = var.log_config_filter
  enable_dynamic_port_allocation      = var.enable_dynamic_port_allocation
  enable_endpoint_independent_mapping = var.enable_endpoint_independent_mapping
  rules                               = var.rules
}
