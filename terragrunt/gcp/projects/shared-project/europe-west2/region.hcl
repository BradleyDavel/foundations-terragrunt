# Regional _global serves products in this project; central DNS, registries and hub connectivity stay in the shared project.
# Project-global services have one owning unit in their selected home region.
locals {
  gcp_region         = "europe-west2"
  gcp_region_code    = "euw2"
  availability_zones = ["europe-west2-a", "europe-west2-b", "europe-west2-c"]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.60.0.0/16"
    preprod    = "10.62.0.0/16"
    production = "10.63.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.10"
    asn         = 65000
    bgp_address = "172.20.0.1"
    cidrs       = ["172.20.0.0/24"]
  }
}
