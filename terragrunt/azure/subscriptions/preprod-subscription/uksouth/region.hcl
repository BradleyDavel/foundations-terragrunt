# Regional _global serves products in this subscription and region.
# Central networking, DNS and registries remain owned by the shared subscription.
locals {
  azure_region       = "uksouth"
  azure_region_code  = "uks"
  availability_zones = ["1", "2", "3"]
}
