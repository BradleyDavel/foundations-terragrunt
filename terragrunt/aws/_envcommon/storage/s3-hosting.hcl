# For more information on the repository see below.
# https://github.com/cloudposse/terraform-aws-rds
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-s3-website"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl")) #reads account level variables
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))   #reads region level variables(shared)
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}


inputs = {
  parent_zone_id                    = ""
  parent_zone_name                  = ""
  index_document                    = "index.html"
  redirect_all_requests_to          = ""
  error_document                    = "404.html"
  cors_max_age_seconds              = 3600
  logs_enabled                      = false
  logs_standard_transition_days     = 30
  logs_glacier_transition_days      = 60
  logs_expiration_days              = 90
  versioning_enabled                = true
  force_destroy                     = false
  encryption_enabled                = false
  allow_ssl_requests_only           = true
  cors_allowed_headers              = ["*"]
  cors_allowed_methods              = ["GET"]
  cors_allowed_origins              = ["*"]
  cors_expose_headers               = ["ETag"]
  replication_source_principal_arns = []
  deployment_arns                   = {}
  deployment_actions = [
    "s3:PutObject",
    "s3:PutObjectAcl",
    "s3:GetObject",
    "s3:DeleteObject",
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads",
    "s3:GetBucketLocation",
    "s3:AbortMultipartUpload"
  ]
}
