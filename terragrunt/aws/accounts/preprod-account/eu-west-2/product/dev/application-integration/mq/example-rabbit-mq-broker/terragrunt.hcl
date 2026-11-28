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
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/application-integration/mq-broker.hcl"
  expose = true
}

dependency "eks" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/containers/eks/example-cluster"
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
