# For more information on the repository see below.
# https://github.com/cloudposse/terraform-aws-rds
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-rds"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  default_name     = "domain"
  instance_class_by_environment = {
    dev    = "db.t4g.micro"
    qa     = "db.t4g.micro"
    uat    = "db.t4g.medium"
    buffer = "db.t4g.medium"
    prod   = "db.m7g.large"
  }
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  name                                 = local.default_name
  vpc_id                               = dependency.vpc.outputs.vpc_id
  enable_db_bootstrap                  = false
  aws_profile                          = local.account_vars.locals.aws_profile
  aws_region                           = local.region_vars.locals.aws_region
  availability_zone                    = tolist(local.region_vars.locals.availability_zones)[0]
  db_parameter_group                   = local.default_name
  host_name                            = "${local.product_vars.locals.product_name}-db.${local.environment_vars.locals.environment}"
  dns_zone_id                          = "<zone-id>"
  database_name                        = local.product_vars.locals.product_name
  instance_class                       = lookup(local.instance_class_by_environment, local.environment_vars.locals.environment, "db.t4g.micro")
  major_engine_version                 = "17"
  engine_version                       = "17.5"
  database_port                        = 5432
  database_user                        = "admin_user"
  database_sub_user                    = "db_user"
  deletion_protection                  = true
  multi_az                             = false
  storage_type                         = "gp3"
  storage_encrypted                    = true
  allocated_storage                    = 20
  max_allocated_storage                = 0
  engine                               = "postgres"
  publicly_accessible                  = false
  allow_major_version_upgrade          = false
  auto_minor_version_upgrade           = false
  apply_immediately                    = true
  maintenance_window                   = "Sun:03:00-Sun:04:00"
  backup_window                        = "18:00-20:00"
  skip_final_snapshot                  = true
  backup_retention_period              = 35
  parameter_group_name                 = "default.postgres17"
  iam_database_authentication_enabled  = true
  database_manage_master_user_password = true
  security_group_ids                   = [dependency.vpc.outputs.vpc_default_security_group_id]
  subnet_ids                           = flatten(values(dependency.vpc.outputs.isolated_az_subnet_ids))
  allowed_cidr_blocks                  = ""
  # Weekday development schedule. Change these values when the team's normal
  # working hours or timezone changes.
  schedule_enabled          = false
  schedule_timezone         = "Africa/Johannesburg"
  start_schedule_expression = "cron(0 8 ? * MON-FRI *)"
  stop_schedule_expression  = "cron(0 18 ? * MON-FRI *)"

}
