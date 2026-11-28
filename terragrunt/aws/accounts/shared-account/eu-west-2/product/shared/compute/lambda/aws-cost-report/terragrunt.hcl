# Shared-account weekly cost report; platform-jobs CI deploys the Lambda image to same-account ECR.
# Assume the management-account cost-report-cross-account-access role for consolidated billing data.
# No VPC configuration: billing APIs, Slack and email use public endpoints.

locals {
  account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars  = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))

  shared_account_id = local.account_vars.locals.aws_account_id # 246483016045
  mgmt_account_id   = "042545046417"
  region            = local.region_vars.locals.aws_region # eu-west-2

  ecr_repo            = "organization/lambda/aws-cost-report"
  bootstrap_image_uri = "${local.shared_account_id}.dkr.ecr.${local.region}.amazonaws.com/${local.ecr_repo}:latest"

  cost_role_arn = "arn:aws:iam::${local.mgmt_account_id}:role/cost-report-cross-account-access"

  # Secrets live in THIS (shared) account. Create out-of-band:
  #   organization/cost-report/slack-bot-token  (plain string OR {"token":"xoxb-..."})
  #   organization/cost-report/gmail            ({"email":"...","app_password":"..."})
  secret_prefix_arn = "arn:aws:secretsmanager:${local.region}:${local.shared_account_id}:secret:organization/cost-report/*"
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/compute/lambda/lambda.hcl"
  expose = true
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/network/vpc/main"
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
