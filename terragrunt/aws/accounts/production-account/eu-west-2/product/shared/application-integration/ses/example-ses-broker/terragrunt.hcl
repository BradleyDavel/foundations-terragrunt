locals {
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/application-integration/ses.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

# Adopt the configured SES identity and DKIM through import blocks.
# Remove the blocks after confirming the resources are in state and the plan has no changes.
generate "ses_identity_import" {
  path      = "ses_identity_import.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
import {
  to = aws_ses_domain_identity.ses_domain[0]
  id = ${jsonencode(include.envcommon.inputs.domain)}
}

import {
  to = aws_ses_domain_dkim.ses_domain_dkim[0]
  id = ${jsonencode(include.envcommon.inputs.domain)}
}
EOF
}

inputs = {}
