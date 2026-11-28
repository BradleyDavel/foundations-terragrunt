# Default to on-demand billing for bursty, low-volume workloads.
# DynamoDB uses regional AWS APIs and does not require a VPC dependency.

locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-dynamodb-table"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

inputs = {
  table_name = "<table-name>"
  hash_key   = "id"
  key_attributes = [
    {
      name = "id"
      type = "S"
    }
  ]

  billing_mode                       = "PAY_PER_REQUEST"
  range_key                          = ""
  ttl_attribute_name                 = ""
  point_in_time_recovery_enabled     = true
  deletion_protection_enabled        = true
  server_side_encryption_kms_key_arn = ""
}
