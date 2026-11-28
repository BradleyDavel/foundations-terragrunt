# Publish prompts in the production workers' account; workers resolve them using their IRSA roles.
# Apply this role before the bedrock-configs workflow references it, or OIDC role assumption fails.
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

# The GitHub OIDC provider this role trusts is registered by
# ../../oidc-providers in this account.
dependencies {
  paths = ["${dirname(find_in_parent_folders("environment.hcl"))}/security/oidc-providers"]
}

inputs = {}
