# For more information on the repository see below.
# https://github.com/cloudposse/terraform-aws-api-gateway
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-api-gateway"
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  name                = "api-gateway"
  stage_name          = local.environment_vars.locals.environment
  vpc_id              = dependency.vpc.outputs.vpc_id
  vpc_link_subnet_ids = sort(values(dependency.vpc.outputs.private_az_subnet_ids))
}
