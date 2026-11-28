locals {
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))

  # Marketplace-backed models use their own Cost Explorer SERVICE values.
  bedrock_service_values = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/management-governance/bedrock-cost-services.hcl").locals.bedrock_service_values
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/management-governance/aws-budget-slack-alerts.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
