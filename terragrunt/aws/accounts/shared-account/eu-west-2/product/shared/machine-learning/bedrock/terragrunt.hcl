locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-mq-broker"
  account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  cfg = get_env("BEDROCK_CONFIGS_DIR", "${get_terragrunt_dir()}/configs")
  guardrail = jsondecode(file("${local.cfg}/gaurd_rails/guard_rail.json"))
  agent_cfg = jsondecode(file("${local.cfg}/agent.json"))
  prompts         = {
    for f in fileset("${local.cfg}/prompts", "*.json") :
    trimsuffix(f, ".json") => jsondecode(file("${local.cfg}/prompts/${f}"))
  }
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
