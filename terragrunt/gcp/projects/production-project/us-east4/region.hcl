# Regional _global serves products in this project; central DNS, registries and hub connectivity stay in the shared project.
# Project-global services have one owning unit in their selected home region.
locals {
  gcp_region         = "us-east4"
  gcp_region_code    = "use4"
  availability_zones = ["us-east4-a", "us-east4-b", "us-east4-c"]
}
