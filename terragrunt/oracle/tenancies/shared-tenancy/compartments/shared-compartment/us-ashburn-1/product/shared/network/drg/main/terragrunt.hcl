include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/network/networking.hcl"
  expose = true
}

locals {
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  shared_region    = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/tenancies/shared-tenancy/compartments/shared-compartment/us-ashburn-1/region.hcl")
  network_cidrs    = local.shared_region.locals.network_cidrs
  vpn_peer         = local.shared_region.locals.vpn_peer
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {
  network_configuration = {
    default_compartment_id = local.compartment_vars.locals.oci_compartment_ocid
    network_configuration_categories = {
      HUB = {
        non_vcn_specific_gateways = {
          dynamic_routing_gateways = {
            HUB-DRG = {
              display_name = "shared-drg"
            }
          }
          customer_premises_equipments = {
            EXTERNAL-CPE = {
              ip_address = local.vpn_peer.ip_address
            }
          }
          ipsecs = {
            EXTERNAL-VPN = {
              display_name  = "external-vpn"
              cpe_key       = "EXTERNAL-CPE"
              drg_key       = "HUB-DRG"
              static_routes = []
              tunnels_management = {
                tunnel_1 = {
                  routing     = "BGP"
                  ike_version = "V2"
                  bgp_session_info = {
                    customer_bgp_asn      = tostring(local.vpn_peer.asn)
                    customer_interface_ip = "169.254.81.2/30"
                    oracle_interface_ip   = "169.254.81.1/30"
                  }
                }
                tunnel_2 = {
                  routing     = "BGP"
                  ike_version = "V2"
                  bgp_session_info = {
                    customer_bgp_asn      = tostring(local.vpn_peer.asn)
                    customer_interface_ip = "169.254.81.6/30"
                    oracle_interface_ip   = "169.254.81.5/30"
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
