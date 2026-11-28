locals {
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))

  shared_account_vars = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/accounts/shared-account/account.hcl")

  account_name = local.account_vars.locals.aws_account_name
  account_id   = local.account_vars.locals.aws_account_id
  aws_region   = local.region_vars.locals.aws_region
  aws_profile  = local.account_vars.locals.aws_profile

  # Replace these state backend settings for your organization.
  state_bucket_region      = "eu-west-2"
  state_bucket_region_abbr = local.region_vars.locals.aws_region_code
  state_bucket_environment = "shared"
  state_bucket_prefix      = "organization"
  state_bucket_profile     = "shared"
  state_bucket_role        = "${local.state_bucket_environment}-tfstate"
  state_bucket_account_id  = "000000000000"
  state_bucket_owner       = "platform-team"

  context = {
    namespace        = local.product_vars.locals.product_name
    environment      = local.environment_vars.locals.environment
    attributes       = [local.region_vars.locals.aws_region_code]
    delimiter        = "-"
    label_key_case   = "lower"
    label_value_case = "lower"
    label_order      = ["namespace", "name", "attributes", "environment"]
    tags             = local.product_vars.locals.tags
  }
}

generate "provider" {
  path      = "provider_override.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
    terraform {
      required_version = ">= 1.0"
      required_providers {
        aws = {
          source  = "hashicorp/aws"
          version = "~> 6.0"
        }
      }
    }
    provider "aws" {
      region  = "${local.aws_region}"
      profile = "${local.aws_profile}"
      default_tags {
        tags = {}
      }
    }
  EOF
}

generate "shared_provider" {
  path      = "shared_provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
    provider "aws" {
      alias   = "shared"
      region  = "${local.aws_region}"
      profile = "${local.shared_account_vars.locals.aws_profile}"
    }
  EOF
}

remote_state {
  backend = "s3"
  config = {
    encrypt        = true
    bucket         = "${local.state_bucket_prefix}-tf-state"
    key            = "aws/${path_relative_to_include()}/terraform.tfstate"
    region         = "${local.state_bucket_region}"
    dynamodb_table = "${local.state_bucket_prefix}-terraform-locks"
    profile        = "${local.state_bucket_profile}"

    s3_bucket_tags = {
      Name        = "${local.state_bucket_prefix}-terraform-state"
      environment = local.context.environment
      cost-center = local.state_bucket_prefix
      owner       = local.state_bucket_owner
    }
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}

inputs = merge(
  local.context,
  local.account_vars.locals,
  local.product_vars.locals,
  local.region_vars.locals,
  local.environment_vars.locals
)


