locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-neptune"
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"

  mock_outputs_allowed_terraform_commands = ["validate", "render"]
  mock_outputs = {
    vpc_id = "vpc-00000000000000000"
    isolated_az_subnet_ids = {
      "eu-west-2a" = ["subnet-00000000000000001"]
      "eu-west-2b" = ["subnet-00000000000000002"]
    }
  }
}

inputs = {
  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = sort(flatten(values(dependency.vpc.outputs.isolated_az_subnet_ids)))

  engine_version = "1.4.7.0"
  instance_class = "db.t4g.medium"
  instance_count = 1
  storage_type   = "standard"
  port           = 8182

  iam_database_authentication_enabled = true
  backup_retention_period             = 1
  apply_immediately                   = true
  auto_minor_version_upgrade          = true
  deletion_protection                 = false
  skip_final_snapshot                 = true

  # SCALING
  # Weekday development schedule. Change these values when the team's normal
  # working hours or timezone changes.
  schedule_enabled          = false
  schedule_timezone         = "Africa/Johannesburg"
  start_schedule_expression = "cron(0 8 ? * MON-FRI *)"
  stop_schedule_expression  = "cron(0 18 ? * MON-FRI *)"

  # Keep paid log exports off for routine dev testing. Enable only while
  # troubleshooting; the module enforces short retention when they are enabled.
  enabled_cloudwatch_logs_exports = []
  cloudwatch_log_retention_days    = 7

  # Allow developers connected through the shared VPN to test Neptune
  # locally. IAM-authenticated requests are still required.
  allowed_cidr_blocks = [
    "10.7.0.0/20",
  ]
}
