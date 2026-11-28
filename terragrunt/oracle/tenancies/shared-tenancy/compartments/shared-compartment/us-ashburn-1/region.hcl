# Regional _global spans products in this compartment.
# Central networking, DNS, registries and transit remain in the shared tenancy.
# Tenancy-wide resources have one owner in the home region.
locals {
  oci_region                  = "us-ashburn-1"
  oci_region_code             = "iad"
  availability_domains        = { "1" = "<availability-domain-1>", "2" = "<availability-domain-2>", "3" = "<availability-domain-3>" }
  availability_domain_numbers = [1, 2, 3]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.84.0.0/16"
    preprod    = "10.86.0.0/16"
    production = "10.87.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.20"
    asn         = 65001
    bgp_address = "172.21.0.1"
    cidrs       = ["172.21.0.0/24"]
  }
}
