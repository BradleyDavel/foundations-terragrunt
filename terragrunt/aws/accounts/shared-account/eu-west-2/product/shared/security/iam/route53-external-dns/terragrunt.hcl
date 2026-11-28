include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/security/iam/iam-role.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

locals {
  trusted_account_ids = [
    "943244195577", # AI Preprod
    "774673469517", # Example Production
    "891377072551", # Preprod
    "246483016045"  # Shared
  ]
  hosted_zone_ids = ["*"]

  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

inputs = {}
