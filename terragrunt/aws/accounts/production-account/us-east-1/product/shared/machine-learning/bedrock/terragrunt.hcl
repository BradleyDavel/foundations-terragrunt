locals {
  capability_profile_source       = "arn:aws:bedrock:us-east-1:${local.account_vars.locals.aws_account_id}:inference-profile/us.anthropic.claude-sonnet-4-6"
  capability_profile_environments = ["buffer", "prod"]
  capability_profile_workers = {
    "ai-101-assistant"            = "generic-worker"
    "compliance-document-extract" = "compliance-worker"
    "ai-074-policy-decision"      = "compliance-worker"
  }
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-mq-broker"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/machine-learning/bedrock.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
