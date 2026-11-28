locals {
  aws_region         = "us-east-1"
  aws_region_code    = "use1"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

  # Example address plan and external BGP peer for this region only; replace before deployment.
  network_cidrs = {
    shared     = "10.24.0.0/16"
    preprod    = "10.26.0.0/16"
    production = "10.27.0.0/16"
  }
  vpn_peer = {
    ip_address  = "203.0.113.20"
    asn         = 65001
    bgp_address = "172.21.0.1"
    cidrs       = ["172.21.0.0/24"]
  }
}
