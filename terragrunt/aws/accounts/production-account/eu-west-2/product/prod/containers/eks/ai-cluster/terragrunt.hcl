include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/containers/eks.hcl"
  expose = true
}

locals {
  environment_dir  = dirname(find_in_parent_folders("environment.hcl"))
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

terraform {
  source = include.envcommon.locals.base_source_url
}

dependency "rds" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/database/rds/example-ai-database"
}

inputs = {}
