# Management scope: security and billing only; no application workloads or workload network attachments.
locals {
  aws_region         = "eu-west-2"
  aws_region_code    = "euw2"
  availability_zones = ["eu-west-2a", "eu-west-2b", "eu-west-2c", "eu-west-2d"]
}
