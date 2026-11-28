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
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/security/iam/iam-role.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

# The utilities-cluster OIDC provider is registered in this (shared) account by
# the EKS cluster module (same cluster already does IRSA for external-secrets),
# so no terragrunt dependency is needed — the trust policy references its ARN.

inputs = {}
