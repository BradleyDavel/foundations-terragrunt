locals {
  base_source_url  = "git::https://github.com/cloudposse/terraform-aws-iam-role.git?ref=v0.22.0"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

inputs = {
  name        = "example-role"
  policy_name = "example-policy"

  role_description         = "Example IAM role"
  use_fullname             = false
  policy_document_count    = 0
  max_session_duration     = 3600
  permissions_boundary     = ""
  policy_description       = ""
  instance_profile_enabled = false
  path                     = "/"
  inline_policy_enabled    = true
  assume_role_policy       = ""

  principals             = {}
  policy_documents       = []
  managed_policy_arns    = []
  assume_role_actions    = ["sts:AssumeRole"]
  assume_role_conditions = []
}


