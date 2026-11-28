locals {
  product_vars        = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  account_vars        = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars         = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars    = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  shared_account_id   = "246483016045"
  prod_account_id     = "774673469517"
  region              = "eu-west-2"
  ecr_repo            = "organization/lambda/outreach-lead-engine"
  bootstrap_image_uri = "${local.shared_account_id}.dkr.ecr.${local.region}.amazonaws.com/${local.ecr_repo}:latest"
  sightings_table     = "outreach-lead-engine-sightings"
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/compute/lambda/lambda.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

dependency "sightings" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/database/dynamodb/outreach-lead-engine-sightings"

  mock_outputs = {
    table_name = local.sightings_table
    table_arn  = "arn:aws:dynamodb:${local.region}:${local.prod_account_id}:table/${local.sightings_table}"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan", "validate-inputs"]
}

inputs = {}
