# Regional _global serves products in this project; central DNS, registries and hub connectivity stay in the shared project.
# Project-global services have one owning unit in their selected home region.
locals {
  gcp_region         = "europe-west2"
  gcp_region_code    = "euw2"
  availability_zones = ["europe-west2-a", "europe-west2-b", "europe-west2-c"]
}
