# Regional _global spans products in this compartment.
# Central networking, DNS, registries and transit remain in the shared tenancy.
# Tenancy-wide resources have one owner in the home region.
locals {
  oci_region                  = "uk-london-1"
  oci_region_code             = "lhr"
  availability_domains        = { "1" = "<availability-domain-1>", "2" = "<availability-domain-2>", "3" = "<availability-domain-3>" }
  availability_domain_numbers = [1, 2, 3]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.80.0.0/16"
    preprod    = "10.82.0.0/16"
    production = "10.83.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.10"
    asn         = 65000
    bgp_address = "172.20.0.1"
    cidrs       = ["172.20.0.0/24"]
  }
}
