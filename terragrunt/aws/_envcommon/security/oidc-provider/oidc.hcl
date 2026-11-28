locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-oidc"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}


inputs = {
  enabled = true

  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]

  additional_resource_tags = {
    Service = "github-actions"
    Managed = "terraform"
  }
}
