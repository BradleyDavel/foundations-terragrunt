locals {
  product_vars = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))

  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
}
include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/compute/ec2/ec2.hcl"
  expose = true
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl", "product.hcl"))}/shared/network/vpc/main"
}

terraform {
  source = include.envcommon.locals.base_source_url
}


inputs = {}
