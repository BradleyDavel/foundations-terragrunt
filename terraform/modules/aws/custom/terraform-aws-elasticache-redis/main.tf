locals {
  enabled = module.this.enabled
}

# Generate the auth token once and retain it in state.
# Allowed token length: 16-128; special characters: ! & # % ^ < > -
resource "random_password" "auth_token" {
  count   = local.enabled && var.redis_secret_enabled ? 1 : 0
  length  = 32
  special = false
}

# ---------------------------------------------------------------------------
# Upstream cloudposse module
# ---------------------------------------------------------------------------
module "redis" {
  source = "git::https://github.com/cloudposse/terraform-aws-elasticache-redis.git//?ref=v2.0.0"

  # Auth token — use generated password when secret integration is enabled
  # auth_token_update_strategy must be "SET" on first create; "ROTATE" is for updates only
  auth_token                 = local.enabled && var.redis_secret_enabled ? random_password.auth_token[0].result : null
  auth_token_update_strategy = local.enabled && var.redis_secret_enabled ? "SET" : null

  # Network
  vpc_id  = var.vpc_id
  subnets = var.subnets

  # Sizing
  cluster_size  = var.cluster_size
  instance_type = var.instance_type

  # Engine
  engine_version = var.engine_version
  family         = var.family

  # Encryption
  at_rest_encryption_enabled = var.at_rest_encryption_enabled
  transit_encryption_enabled = var.transit_encryption_enabled

  # HA
  automatic_failover_enabled = var.automatic_failover_enabled
  multi_az_enabled           = var.multi_az_enabled

  # Maintenance
  apply_immediately  = var.apply_immediately
  maintenance_window = var.maintenance_window

  # Security group
  allowed_cidr_blocks             = var.allowed_cidr_blocks
  additional_security_group_rules = var.additional_security_group_rules

  # Parameters
  parameter = var.parameter

  context = module.this.context
}

# ---------------------------------------------------------------------------
# Secrets Manager — store host + password for ESO to sync into k8s
# ---------------------------------------------------------------------------
resource "aws_secretsmanager_secret" "redis" {
  count = local.enabled && var.redis_secret_enabled ? 1 : 0

  name                    = "${module.this.id}-credentials"
  description             = "ElastiCache Redis credentials for ${module.this.id}"
  recovery_window_in_days = var.redis_secret_recovery_window_in_days
  tags                    = module.this.tags
}

resource "aws_secretsmanager_secret_version" "redis" {
  count = local.enabled && var.redis_secret_enabled ? 1 : 0

  secret_id = aws_secretsmanager_secret.redis[0].id
  secret_string = jsonencode({
    CACHE_HOST     = module.redis.endpoint
    CACHE_PASSWORD = random_password.auth_token[0].result
  })

  lifecycle {
    # Don't overwrite the secret on re-plans — password is stable in state
    ignore_changes = [secret_string]
  }
}
