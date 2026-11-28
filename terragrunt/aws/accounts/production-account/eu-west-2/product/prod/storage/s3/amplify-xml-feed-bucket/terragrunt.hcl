locals {
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/storage/s3.hcl"
  expose = true
}

dependency "cloudfront" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/eu-west-2/product/shared/storage/cloudfront-hosting/example-corporate-website"

  mock_outputs = {
    cf_identity_iam_arn = "arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity MOCK"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
