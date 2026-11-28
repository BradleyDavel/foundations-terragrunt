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
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/storage/cloudfront-hosting.hcl"
  expose = true
}

dependency "acm_certificate" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/us-east-1/product/shared/security/certificate-manager"

  mock_outputs = {
    arns = {
      demo_example_com = "arn:aws:acm:us-east-1:246483016045:certificate/00000000-0000-0000-0000-000000000000"
    }
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

dependencies {
  paths = ["${dirname(find_in_parent_folders("environment.hcl"))}/security/iam/github-actions-bot"]
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
