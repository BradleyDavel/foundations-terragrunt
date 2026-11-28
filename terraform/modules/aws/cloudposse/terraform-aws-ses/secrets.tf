# =============================================================================
# SES SMTP Credentials to cloudposse/terraform-aws-ses
# =============================================================================

locals {
  smtp_secret_enabled = local.create_user_enabled && var.smtp_secret_enabled
}

data "aws_region" "smtp" {
  count = local.smtp_secret_enabled ? 1 : 0
}

resource "aws_secretsmanager_secret" "smtp" {
  count = local.smtp_secret_enabled ? 1 : 0

  name                    = coalesce(var.smtp_secret_name, "${module.this.id}-smtp")
  description             = "SES SMTP credentials for ${var.domain}"
  recovery_window_in_days = var.smtp_secret_recovery_window_in_days
  tags                    = module.this.tags
}

resource "aws_secretsmanager_secret_version" "smtp" {
  count = local.smtp_secret_enabled ? 1 : 0

  secret_id = aws_secretsmanager_secret.smtp[0].id
  secret_string = jsonencode({
    username       = module.ses_user.access_key_id
    password       = module.ses_user.ses_smtp_password_v4
    smtp_host      = "email-smtp.${data.aws_region.smtp[0].region}.amazonaws.com"
    smtp_port      = 587
    domain         = var.domain
    connection_uri = "smtp://${urlencode(module.ses_user.access_key_id)}:${urlencode(module.ses_user.ses_smtp_password_v4)}@email-smtp.${data.aws_region.smtp[0].region}.amazonaws.com:587/?starttls=true"
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

resource "aws_secretsmanager_secret" "additional_smtp" {
  for_each = local.smtp_secret_enabled ? local.additional_ses_users : toset([])

  name                    = "${module.this.id}-${each.key}-smtp"
  description             = "SES SMTP credentials for ${each.key} (${var.domain})"
  recovery_window_in_days = var.smtp_secret_recovery_window_in_days
  tags                    = module.this.tags
}

resource "aws_secretsmanager_secret_version" "additional_smtp" {
  for_each = local.smtp_secret_enabled ? local.additional_ses_users : toset([])

  secret_id = aws_secretsmanager_secret.additional_smtp[each.key].id
  secret_string = jsonencode(merge(
    {
      username       = aws_iam_access_key.additional_ses_user[each.key].id
      password       = aws_iam_access_key.additional_ses_user[each.key].ses_smtp_password_v4
      smtp_host      = "email-smtp.${data.aws_region.smtp[0].region}.amazonaws.com"
      smtp_port      = 587
      domain         = var.domain
      connection_uri = "smtp://${urlencode(aws_iam_access_key.additional_ses_user[each.key].id)}:${urlencode(aws_iam_access_key.additional_ses_user[each.key].ses_smtp_password_v4)}@email-smtp.${data.aws_region.smtp[0].region}.amazonaws.com:587/?starttls=true"
    },
    contains(var.additional_ses_users_with_direct_sms, each.key) ? {
      aws_access_key_id     = aws_iam_access_key.additional_ses_user[each.key].id
      aws_secret_access_key = aws_iam_access_key.additional_ses_user[each.key].secret
      aws_region            = data.aws_region.smtp[0].region
    } : {}
  ))
}
