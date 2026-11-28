locals {
  # Local copy of cloudposse/terraform-aws-ssm-parameter-store 0.13.0 that never
  # updates existing parameters (ignore_changes = all); see the module's main.tf.
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ssm-parameter-store"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

terraform {
  source = local.base_source_url
}

inputs = {
  parameter_read = []

  parameter_write = []

  kms_arn = ""

  parameter_write_defaults = {
    description     = null
    type            = "String"
    tier            = "Standard"
    overwrite       = "false"
    allowed_pattern = null
    data_type       = "text"
  }

  ignore_value_changes = true
}
