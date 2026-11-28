locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-mq-broker"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

terraform {
  source = local.base_source_url
}

inputs = {
  name                       = "mq-broker"
  vpc_id                     = dependency.vpc.outputs.vpc_id
  subnet_ids                 = [flatten(values(dependency.vpc.outputs.private_az_subnet_ids))[0]]
  engine_type                = "RabbitMQ"
  engine_version             = "3.13"
  deployment_mode            = "SINGLE_INSTANCE"
  host_instance_type         = "mq.m7g.medium" #Brad P approved instance type for RabbitMQ Brad D deployed
  publicly_accessible        = false
  ssm_parameters_enabled     = true
  ssm_path                   = "${local.product_vars.locals.product_name}/${local.environment_vars.locals.environment}/mq"
  encryption_enabled         = true
  use_aws_owned_key          = true
  general_log_enabled        = true
  audit_log_enabled          = false
  apply_immediately          = true
  auto_minor_version_upgrade = true
  maintenance_day_of_week    = "SUNDAY"
  maintenance_time_of_day    = "03:00"
  maintenance_time_zone      = "UTC"

}
