# For more information on the repository see below.
# https://github.com/cloudposse/terraform-aws-elasticache-redis
locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-elasticache-redis"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  vpc_id  = dependency.vpc.outputs.vpc_id
  subnets = flatten(values(dependency.vpc.outputs.isolated_az_subnet_ids))

  # Sizing — overridden per environment
  cluster_size  = 1
  instance_type = "cache.t3.micro"

  # Engine
  engine_version = "7.1"
  family         = "redis7"

  # Encryption — TLS in-transit, AES at-rest
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  # Single-node (no replica failover) — override to true in prod
  automatic_failover_enabled = false
  multi_az_enabled           = false

  # Apply changes without a maintenance window in non-prod
  apply_immediately  = true
  maintenance_window = "sun:03:00-sun:04:00"

  # Do NOT use allowed_cidr_blocks — the module's security group merges two rule objects
  # with merge() into a single flat map, which normalize.tf then iterates as key/value pairs
  # (strings/numbers) instead of rule objects. Use additional_security_group_rules instead.
  allowed_cidr_blocks = []

  additional_security_group_rules = [
    {
      key       = "redis-ingress"
      type      = "ingress"
      from_port = 6379
      to_port   = 6379
      protocol  = "tcp"
      cidr_blocks = concat(
        flatten(values(dependency.vpc.outputs.private_az_subnet_cidr_blocks)),
        ["10.7.0.0/20"]
      )
      description = "Allow Redis from EKS private subnets and VPN"
    }
  ]

  # Auto-generate auth token and store CACHE_HOST + CACHE_PASSWORD in Secrets Manager
  redis_secret_enabled                 = true
  redis_secret_recovery_window_in_days = 0

  # Sensible defaults
  parameter = [
    {
      name  = "lazyfree-lazy-eviction"
      value = "yes"
    },
    {
      name  = "lazyfree-lazy-expire"
      value = "yes"
    }
  ]
}
