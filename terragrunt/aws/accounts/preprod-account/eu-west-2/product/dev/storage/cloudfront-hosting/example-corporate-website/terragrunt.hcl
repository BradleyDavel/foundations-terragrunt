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

# *.dev.example.com cert lives in us-east-1 (required by CloudFront).
# It is managed in the preprod us-east-1 shared cert manager under key dev_eu_example_com.
dependency "acm_certificate" {
  config_path = "${dirname(find_in_parent_folders("root.hcl"))}/accounts/preprod-account/us-east-1/product/shared/security/certificate-manager"

  mock_outputs = {
    arns = {
      dev_eu_example_com = "arn:aws:acm:us-east-1:891377072551:certificate/00000000-0000-0000-0000-000000000000"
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
