locals {
  # RabbitMQ does not support audit logs — guard against invalid config.
  audit_log_enabled = var.engine_type == "ActiveMQ" ? var.audit_log_enabled : false

  broker_port = var.engine_type == "RabbitMQ" ? 5671 : 61617

  security_group_rules = concat(
    [
      for security_group_id in var.allowed_security_group_ids : {
        type                     = "ingress"
        from_port                = local.broker_port
        to_port                  = local.broker_port
        protocol                 = "tcp"
        source_security_group_id = security_group_id
        description              = "Allow broker traffic from ${security_group_id}"
      }
    ],
    [
      for cidr_block in var.allowed_cidr_blocks : {
        type        = "ingress"
        from_port   = local.broker_port
        to_port     = local.broker_port
        protocol    = "tcp"
        cidr_blocks = [cidr_block]
        description = "Allow broker traffic from ${cidr_block}"
      }
    ]
  )
}

# =============================================================================
# Admin credentials
# =============================================================================

resource "random_password" "admin" {
  count = module.this.enabled ? 1 : 0

  length           = 32
  special          = true
  override_special = "!#$%&*()-_+[]{}<>?"

  lifecycle {
    # RabbitMQ users cannot be updated via the Amazon MQ users API after broker creation.
    ignore_changes = [length, special, override_special]
  }
}

# =============================================================================
# Security group
# =============================================================================

module "security_group" {
  source  = "cloudposse/security-group/aws"
  version = "2.2.0"

  allow_all_egress = true
  rules            = local.security_group_rules
  vpc_id           = var.vpc_id

  enabled = module.this.enabled
  context = module.this.context
}

resource "aws_vpc_security_group_ingress_rule" "additional_security_groups" {
  for_each = module.this.enabled ? toset(var.additional_ingress_security_group_ids) : []

  security_group_id            = module.security_group.id
  referenced_security_group_id = each.value
  ip_protocol                  = "tcp"
  from_port                    = local.broker_port
  to_port                      = local.broker_port
  description                  = "Allow broker traffic from ${each.value}"
}

resource "aws_vpc_security_group_ingress_rule" "additional_cidr_blocks" {
  for_each = module.this.enabled ? toset(var.additional_ingress_cidr_blocks) : []

  security_group_id = module.security_group.id
  cidr_ipv4         = each.value
  ip_protocol       = "tcp"
  from_port         = local.broker_port
  to_port           = local.broker_port
  description       = "Allow broker traffic from ${each.value}"
}

# =============================================================================
# MQ broker
# =============================================================================

resource "aws_mq_broker" "default" {
  count = module.this.enabled ? 1 : 0

  broker_name        = module.this.id
  engine_type        = var.engine_type
  engine_version     = var.engine_version
  host_instance_type = var.host_instance_type
  deployment_mode    = var.deployment_mode
  subnet_ids         = var.subnet_ids
  security_groups    = [module.security_group.id]

  publicly_accessible        = var.publicly_accessible
  apply_immediately          = var.apply_immediately
  auto_minor_version_upgrade = var.auto_minor_version_upgrade

  user {
    username = "admin"
    password = random_password.admin[0].result
  }

  logs {
    general = var.general_log_enabled
    audit   = local.audit_log_enabled
  }

  maintenance_window_start_time {
    day_of_week = var.maintenance_day_of_week
    time_of_day = var.maintenance_time_of_day
    time_zone   = var.maintenance_time_zone
  }

  dynamic "encryption_options" {
    for_each = var.encryption_enabled ? [1] : []
    content {
      use_aws_owned_key = var.use_aws_owned_key
      kms_key_id        = var.use_aws_owned_key ? null : var.kms_key_id
    }
  }

  tags = module.this.tags

  lifecycle {
    # RabbitMQ does not support changing security groups on an existing broker.
    ignore_changes = [security_groups]
  }
}

# =============================================================================
# SSM Parameter Store
# =============================================================================

resource "aws_ssm_parameter" "username" {
  count = module.this.enabled && var.ssm_parameters_enabled ? 1 : 0

  name        = "/${var.ssm_path}/username"
  description = "MQ broker admin username for ${module.this.id}"
  type        = "String"
  value       = "admin"
  tags        = module.this.tags
}

resource "aws_ssm_parameter" "password" {
  count = module.this.enabled && var.ssm_parameters_enabled ? 1 : 0

  name        = "/${var.ssm_path}/password"
  description = "MQ broker admin password for ${module.this.id}"
  type        = "SecureString"
  value       = random_password.admin[0].result
  tags        = module.this.tags
}

resource "aws_ssm_parameter" "endpoint" {
  count = module.this.enabled && var.ssm_parameters_enabled ? 1 : 0

  name        = "/${var.ssm_path}/endpoint"
  description = "MQ broker primary endpoint for ${module.this.id}"
  type        = "String"
  value       = try(aws_mq_broker.default[0].instances[0].endpoints[0], "")
  tags        = module.this.tags
}

# =============================================================================
# Secrets Manager
# =============================================================================

resource "aws_secretsmanager_secret" "mq" {
  count = module.this.enabled && var.mq_secret_enabled ? 1 : 0

  name                    = coalesce(var.mq_secret_name, "${module.this.id}-mq")
  description             = "MQ broker credentials for ${module.this.id}"
  recovery_window_in_days = var.mq_secret_recovery_window_in_days
  tags                    = module.this.tags
}

resource "aws_secretsmanager_secret_version" "mq" {
  count = module.this.enabled && var.mq_secret_enabled ? 1 : 0

  secret_id = aws_secretsmanager_secret.mq[0].id
  secret_string = jsonencode({
    username = "admin"
    password = random_password.admin[0].result
    endpoint = try(aws_mq_broker.default[0].instances[0].endpoints[0], "")
  })
}
