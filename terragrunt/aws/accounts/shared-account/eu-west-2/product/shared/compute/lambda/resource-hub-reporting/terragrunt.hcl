# Resource Hub reporting infrastructure; platform-jobs CI deploys the image from shared-account ECR.
# Bootstrap with :latest; the module ignores later image_uri changes to preserve CI deployments.

locals {
  product_vars        = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  account_vars        = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars         = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  shared_account_id   = "246483016045"
  region              = "eu-west-2"
  ecr_repo            = "organization/lambda/resource-hub-weekly-report"
  bootstrap_image_uri = "${local.shared_account_id}.dkr.ecr.${local.region}.amazonaws.com/${local.ecr_repo}:latest"

  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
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
