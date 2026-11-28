# Terragrunt provisions the Lambda infrastructure; application CI deploys function code.
# For image functions, push a bootstrap image and set package_type = "Image" with image_uri before apply.
# The module ignores CI-managed source changes; Zip functions use filename, runtime and handler.

locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-lambda"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  # -----------------
  # Core Lambda config
  # -----------------
  architectures = ["arm64"] # Cheaper + faster unless you need x86
  package_type  = "Zip"
  runtime       = "nodejs20.x"    # Override per lambda if needed
  handler       = "index.handler" # Override per lambda
  publish       = false

  memory_size = 512
  timeout     = 15

  description = "lambda function"

  # -----------------
  # Logging & Observability
  # -----------------
  cloudwatch_lambda_insights_enabled = false
  cloudwatch_logs_retention_in_days  = 14
  cloudwatch_logs_kms_key_arn        = null

  tracing_config_mode = "Active" # X-Ray on by default

  # -----------------
  # Environment variables
  # -----------------
  lambda_environment = {
    variables = {

    }
  }

  kms_key_arn = "" # only set if you actually use env vars + custom KMS

  # -----------------
  # Storage
  # -----------------
  ephemeral_storage_size = 512

  # -----------------
  # IAM
  # -----------------
  role_name            = null
  permissions_boundary = ""

  custom_iam_policy_arns = []
  inline_iam_policy      = null
  iam_policy_description = "Provides minimum SSM read permissions."

  ssm_parameter_names = []


  # -----------------
  # Concurrency & reliability
  # -----------------
  reserved_concurrent_executions = -1

  dead_letter_config_target_arn = null

  # -----------------
  # Layers
  # -----------------
  layers = []

  # -----------------
  # Source packaging (override in child)
  # -----------------
  filename         = null
  source_code_hash = ""

  s3_bucket         = null
  s3_key            = null
  s3_object_version = null

  image_uri    = null
  image_config = {}

  # -----------------
  # Invocation permissions
  # -----------------
  invoke_function_permissions = []

  schedule_enabled    = false
  schedule_expression = "rate(60 minutes)"
}


