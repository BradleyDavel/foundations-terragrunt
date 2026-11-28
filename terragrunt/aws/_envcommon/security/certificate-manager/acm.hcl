locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-acm"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}


terraform {
  source = local.base_source_url
}

inputs = {
  certificates = {
    domain_cloud = {
      domain_name                                 = "*.domain.cloud"
      zone_name                                   = "domain.cloud"
      validation_method                           = "DNS"
      process_domain_validation_options           = true
      wait_for_certificate_issued                 = true
      ttl                                         = "300"
      subject_alternative_names                   = []
      certificate_export                          = false
      certificate_transparency_logging_preference = true
    }
    domain_cloud = {
      domain_name                                 = "*.domain.cloud"
      zone_name                                   = "domain.cloud"
      validation_method                           = "DNS"
      process_domain_validation_options           = true
      wait_for_certificate_issued                 = true
      ttl                                         = "300"
      subject_alternative_names                   = []
      certificate_export                          = false
      certificate_transparency_logging_preference = true
    }
  }
}
