# Optional managed secrets, enabled when secrets_enabled is true and secrets is non-empty.
# Leave secret_string unset and populate securely outside IaC; seeded values are ignored after creation.
# The execution role receives secret-read permissions and KMS decrypt access through Secrets Manager.

locals {
  secrets_enabled = local.enabled && var.secrets_enabled && length(var.secrets) > 0
  secrets_map     = { for s in var.secrets : s.name => s }
  secrets_seeded  = { for k, s in local.secrets_map : k => s if s.secret_string != null }
}

resource "aws_secretsmanager_secret" "this" {
  for_each = local.secrets_enabled ? local.secrets_map : {}

  name                    = each.value.name
  description             = each.value.description
  kms_key_id              = each.value.kms_key_id
  recovery_window_in_days = each.value.recovery_window_in_days

  tags = module.this.tags
}

resource "aws_secretsmanager_secret_version" "this" {
  for_each = local.secrets_enabled ? local.secrets_seeded : {}

  secret_id     = aws_secretsmanager_secret.this[each.key].id
  secret_string = each.value.secret_string

  # Seed once; respect any out-of-band value change (rotation, manual edit).
  lifecycle {
    ignore_changes = [secret_string]
  }
}

# Grant the execution role read access to the created secrets.
data "aws_iam_policy_document" "secrets_read" {
  count = local.secrets_enabled ? 1 : 0

  statement {
    sid       = "ReadManagedSecrets"
    actions   = ["secretsmanager:GetSecretValue", "secretsmanager:DescribeSecret"]
    resources = [for s in aws_secretsmanager_secret.this : s.arn]
  }

  statement {
    sid       = "DecryptManagedSecrets"
    actions   = ["kms:Decrypt"]
    resources = ["*"]
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"
      values   = ["secretsmanager.${local.region_name}.amazonaws.com"]
    }
  }
}

resource "aws_iam_role_policy" "secrets_read" {
  count = local.secrets_enabled ? 1 : 0

  name   = "${var.function_name}-managed-secrets-read"
  role   = aws_iam_role.this[0].id
  policy = data.aws_iam_policy_document.secrets_read[0].json
}
