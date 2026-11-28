# Management scope: security and billing only; no application workloads or workload network attachments.
locals {
  azure_region       = "uksouth"
  azure_region_code  = "uks"
  availability_zones = ["1", "2", "3"]
}
