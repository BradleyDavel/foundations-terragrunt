locals {
  aws_region         = "eu-west-2"
  aws_region_code    = "euw2"
  availability_zones = ["eu-west-2a", "eu-west-2b", "eu-west-2c"]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.20.0.0/16"
    preprod    = "10.22.0.0/16"
    production = "10.23.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.10"
    asn         = 65000
    bgp_address = "172.20.0.1"
    cidrs       = ["172.20.0.0/24"]
  }
}
