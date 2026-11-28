# For more information on the repository see below.
# https://github.com/cloudposse/terraform-aws-s3-bucket
locals {
  base_source_url  = "git::https://github.com/cloudposse/terraform-aws-s3-bucket"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}


inputs = {
  # Security settings
  name                         = "vanilla-bucket"
  versioning_enabled           = true
  sse_algorithm                = "AES256"
  allow_encrypted_uploads_only = true
  allow_ssl_requests_only      = true
  acl                          = "private"
  force_destroy                = false
  user_enabled                 = false
  access_key_enabled           = false
}
