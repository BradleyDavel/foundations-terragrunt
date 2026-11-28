locals {
  account_vars  = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  cost_services = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/management-governance/bedrock-cost-services.hcl")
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
