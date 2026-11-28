# Management scope: security and billing only; no application workloads or workload network attachments.
locals {
  gcp_region         = "europe-west2"
  gcp_region_code    = "euw2"
  availability_zones = ["europe-west2-a", "europe-west2-b", "europe-west2-c"]
}
