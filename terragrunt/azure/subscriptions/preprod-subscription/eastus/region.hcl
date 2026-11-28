# Regional _global serves products in this subscription and region.
# Central networking, DNS and registries remain owned by the shared subscription.
locals {
  azure_region       = "eastus"
  azure_region_code  = "eus"
  availability_zones = ["1", "2", "3"]
}
