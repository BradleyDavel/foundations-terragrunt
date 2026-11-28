# Regional _global serves products in this subscription and region.
# Central networking, DNS and registries remain owned by the shared subscription.
locals {
  azure_region       = "uksouth"
  azure_region_code  = "uks"
  availability_zones = ["1", "2", "3"]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.40.0.0/16"
    preprod    = "10.42.0.0/16"
    production = "10.43.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.10"
    asn         = 65000
    bgp_address = "172.20.0.1"
    cidrs       = ["172.20.0.0/24"]
  }
}
