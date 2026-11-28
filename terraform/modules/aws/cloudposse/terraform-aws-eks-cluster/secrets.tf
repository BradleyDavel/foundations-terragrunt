locals {
  default_secrets_manager = {
    CLUSTER_NAME     = module.this.id
    CLUSTER_VERSION  = var.kubernetes_version
    NODE_GROUP_NAME  = aws_eks_node_group.default[0].node_group_name
    SERVICE_NAME     = "eks-cluster"
  }

  rotation_count = var.rotate_secret ? 1 : 0

  secret_string = var.base64_encode_secret ? null : jsonencode(local.default_secrets_manager)

  secret_binary = var.base64_encode_secret ? base64encode(jsonencode(local.default_secrets_manager)) : null
}


resource "aws_secretsmanager_secret" "default" {
  name                           = module.this.id
  description                    = "Secret value for ${module.this.id}"
  kms_key_id                     = var.kms_key_id
  name_prefix                    = var.name_prefix
  policy                         = var.policy
  recovery_window_in_days        = var.recovery_window_in_days
  force_overwrite_replica_secret = var.force_overwrite_replica_secret
  tags                           = module.this.tags

  dynamic "replica" {
    for_each = var.replica
    content {
      region     = replica.value.region
      kms_key_id = replica.value.kms_key_id
    }
  }
  lifecycle {
    ignore_changes = [
      policy,
      tags,
      replica,
      kms_key_id,
    ]
  }
}

resource "aws_secretsmanager_secret_version" "default" {
 secret_id      = aws_secretsmanager_secret.default.id
 secret_string  = local.secret_string
 secret_binary  = local.secret_binary
 version_stages = var.version_stages

 lifecycle {
    ignore_changes = [
      secret_string,
      secret_binary,
      version_stages,
    ]
  }
}

resource "aws_secretsmanager_secret_rotation" "default" {
  count               = local.rotation_count
  secret_id           = aws_secretsmanager_secret.default.id
  rotation_lambda_arn = var.rotation_lambda_arn
  rotate_immediately  = var.rotate_immediately

  # Conditionally include the rotation_rules block if any of its fields are set
  rotation_rules {
    automatically_after_days = lookup(var.rotation_rules, "automatically_after_days", 0)
    duration                 = lookup(var.rotation_rules, "duration", "")
    schedule_expression      = lookup(var.rotation_rules, "schedule_expression", "")
  }
}

