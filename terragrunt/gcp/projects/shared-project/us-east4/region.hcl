# Regional _global serves products in this project; central DNS, registries and hub connectivity stay in the shared project.
# Project-global services have one owning unit in their selected home region.
locals {
  gcp_region         = "us-east4"
  gcp_region_code    = "use4"
  availability_zones = ["us-east4-a", "us-east4-b", "us-east4-c"]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.64.0.0/16"
    preprod    = "10.66.0.0/16"
    production = "10.67.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.20"
    asn         = 65001
    bgp_address = "172.21.0.1"
    cidrs       = ["172.21.0.0/24"]
  }
}
