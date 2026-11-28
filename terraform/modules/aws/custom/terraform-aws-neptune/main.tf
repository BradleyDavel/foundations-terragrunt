locals {
  id = lower(join("-", compact([
    var.namespace,
    var.name,
    var.environment,
  ])))

  tags = merge(var.tags, {
    Name = local.id
  })
}

resource "aws_security_group" "neptune" {
  name        = local.id
  description = "Access to the ${local.id} Neptune cluster"
  vpc_id      = var.vpc_id

  tags = local.tags
}

resource "aws_vpc_security_group_ingress_rule" "neptune" {
  for_each = var.allowed_security_group_ids

  description                  = "Allow Neptune traffic from ${each.value}"
  security_group_id            = aws_security_group.neptune.id
  referenced_security_group_id = each.value
  ip_protocol                  = "tcp"
  from_port                    = var.port
  to_port                      = var.port
}

resource "aws_vpc_security_group_ingress_rule" "neptune_cidr" {
  for_each = var.allowed_cidr_blocks

  description       = "Allow Neptune traffic from ${each.value}"
  security_group_id = aws_security_group.neptune.id
  cidr_ipv4         = each.value
  ip_protocol       = "tcp"
  from_port         = var.port
  to_port           = var.port
}

resource "aws_vpc_security_group_egress_rule" "neptune" {
  security_group_id = aws_security_group.neptune.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_neptune_subnet_group" "this" {
  name        = local.id
  description = "Isolated subnets for ${local.id}"
  subnet_ids  = var.subnet_ids

  tags = local.tags
}

resource "aws_cloudwatch_log_group" "neptune" {
  for_each = toset(var.enabled_cloudwatch_logs_exports)

  name              = "/aws/neptune/${local.id}/${each.value}"
  retention_in_days = var.cloudwatch_log_retention_days

  tags = local.tags
}

resource "aws_neptune_cluster" "this" {
  cluster_identifier                  = local.id
  engine                              = "neptune"
  engine_version                      = var.engine_version
  port                                = var.port
  neptune_subnet_group_name           = aws_neptune_subnet_group.this.name
  vpc_security_group_ids              = [aws_security_group.neptune.id]
  storage_encrypted                   = true
  storage_type                        = var.storage_type
  iam_database_authentication_enabled = var.iam_database_authentication_enabled
  backup_retention_period             = var.backup_retention_period
  preferred_backup_window             = var.preferred_backup_window
  preferred_maintenance_window        = var.preferred_maintenance_window
  enable_cloudwatch_logs_exports      = var.enabled_cloudwatch_logs_exports
  copy_tags_to_snapshot               = true
  deletion_protection                 = var.deletion_protection
  skip_final_snapshot                 = var.skip_final_snapshot
  final_snapshot_identifier           = var.skip_final_snapshot ? null : "${local.id}-final"
  apply_immediately                   = var.apply_immediately

  tags = local.tags

  depends_on = [aws_cloudwatch_log_group.neptune]
}

resource "aws_neptune_cluster_instance" "this" {
  count = var.instance_count

  identifier                   = "${local.id}-${count.index + 1}"
  cluster_identifier           = aws_neptune_cluster.this.id
  engine                       = "neptune"
  instance_class               = var.instance_class
  neptune_subnet_group_name    = aws_neptune_subnet_group.this.name
  publicly_accessible          = false
  auto_minor_version_upgrade   = var.auto_minor_version_upgrade
  apply_immediately            = var.apply_immediately
  preferred_maintenance_window = var.preferred_maintenance_window

  tags = local.tags
}

data "aws_iam_policy_document" "scheduler_assume_role" {
  count = var.schedule_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["scheduler.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "scheduler" {
  count = var.schedule_enabled ? 1 : 0

  name               = "${local.id}-scheduler"
  assume_role_policy = data.aws_iam_policy_document.scheduler_assume_role[0].json

  tags = local.tags
}

data "aws_iam_policy_document" "scheduler" {
  count = var.schedule_enabled ? 1 : 0

  statement {
    actions = [
      "rds:StartDBCluster",
      "rds:StopDBCluster",
    ]
    resources = [aws_neptune_cluster.this.arn]
  }
}

resource "aws_iam_role_policy" "scheduler" {
  count = var.schedule_enabled ? 1 : 0

  name   = "${local.id}-scheduler"
  role   = aws_iam_role.scheduler[0].id
  policy = data.aws_iam_policy_document.scheduler[0].json
}

resource "aws_scheduler_schedule" "start" {
  count = var.schedule_enabled ? 1 : 0

  name                         = "${local.id}-start"
  description                  = "Start the ${local.id} Neptune development cluster"
  schedule_expression          = var.start_schedule_expression
  schedule_expression_timezone = var.schedule_timezone

  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:neptune:startDBCluster"
    role_arn = aws_iam_role.scheduler[0].arn
    input = jsonencode({
      DbClusterIdentifier = aws_neptune_cluster.this.id
    })
  }
}

resource "aws_scheduler_schedule" "stop" {
  count = var.schedule_enabled ? 1 : 0

  name                         = "${local.id}-stop"
  description                  = "Stop the ${local.id} Neptune development cluster"
  schedule_expression          = var.stop_schedule_expression
  schedule_expression_timezone = var.schedule_timezone

  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:neptune:stopDBCluster"
    role_arn = aws_iam_role.scheduler[0].arn
    input = jsonencode({
      DbClusterIdentifier = aws_neptune_cluster.this.id
    })
  }
}
