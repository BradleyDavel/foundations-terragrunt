locals {
  product_vars          = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  account_vars          = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars           = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars      = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  shared_account_id     = "246483016045"
  ecr_repo              = "organization/lambda/recruiter-performance-report"
  region                = "us-east-1"
  bootstrap_image_uri   = "${local.shared_account_id}.dkr.ecr.${local.region}.amazonaws.com/${local.ecr_repo}:latest"
  us_db_secret_arn      = "arn:aws:secretsmanager:us-east-1:774673469517:secret:rds!db-1674ba25-88a8-4832-aaba-f161979a1708-ziRB8U"
  google_sa_secret_name = "organization/candidate-reporting/google-sa"
  google_sa_region      = "eu-west-2"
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

inputs = {}
