locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-vpc"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
}


# The CIDR ranges below will be split evenly across the selected availability zones.
# We standardise on 2 AZs per VPC (2 public, 2 private, and optionally 2 isolated subnets).
inputs = {
  name                        = "vpc"
  subnet_azs                  = slice(local.region_vars.locals.availability_zones, 0, 2)
  enable_flow_log             = true
  internet_gateway_enabled    = true
  use_default_route_tgw_rtb   = true
  private_zone_name           = ""
  public_nat_gateway_enabled  = true
  s3_gateway_endpoint_enabled = true
  ecr_api_endpoint_enabled    = true
  ecr_dkr_endpoint_enabled    = true
  # Every VPC hosts EKS clusters, which find their subnets by these tags
  eks_subnet_discovery_tags_enabled = true
  # private_tgw_routes_cidr_blocks= []
  # public_tgw_routes_cidr_blocks = []
  # transit_gateway_id = null

}
