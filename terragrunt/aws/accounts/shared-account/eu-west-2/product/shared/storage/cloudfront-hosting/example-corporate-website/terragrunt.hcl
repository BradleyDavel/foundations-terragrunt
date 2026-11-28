locals {
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))

  cloudfront_managed_caching_optimized_policy_id             = "658327ea-f89d-4fab-a63d-7e88639e58f6"
  cloudfront_managed_caching_disabled_policy_id              = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
  cloudfront_managed_all_viewer_except_host_header_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
  cloudfront_managed_security_headers_policy_id              = "67f7725c-6f97-4210-82d7-5512b31e9d03"

  example_canonical_function_association = [
    {
      event_type   = "viewer-request"
      function_arn = "arn:aws:cloudfront::246483016045:function/example-canonical-host-and-slash"
    }
  ]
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
      example_com = "arn:aws:acm:us-east-1:246483016045:certificate/00000000-0000-0000-0000-000000000000"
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
