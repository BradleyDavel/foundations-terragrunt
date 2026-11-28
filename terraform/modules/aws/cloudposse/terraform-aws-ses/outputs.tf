output "ses_domain_identity_arn" {
  value       = try(aws_ses_domain_identity.ses_domain[0].arn, "")
  description = "The ARN of the SES domain identity"
}

output "ses_domain_identity_verification_token" {
  value       = try(aws_ses_domain_identity.ses_domain[0].verification_token, "")
  description = "A code which when added to the domain as a TXT record will signal to SES that the owner of the domain has authorised SES to act on their behalf."
}

output "ses_dkim_tokens" {
  value       = try(aws_ses_domain_dkim.ses_domain_dkim.0.dkim_tokens, "")
  description = "A list of DKIM Tokens which, when added to the DNS Domain as CNAME records, allows for receivers to verify that emails were indeed authorized by the domain owner."
}

output "spf_record" {
  value       = try(aws_route53_record.amazonses_spf_record[0].fqdn, "")
  description = "The SPF record for the domain."
}

output "custom_from_domain" {
  value       = try(join("", aws_ses_domain_mail_from.custom_mail_from[*].mail_from_domain))
  description = "The custom mail FROM domain"
}

output "user_name" {
  value       = module.ses_user.user_name
  description = "Normalized IAM user name."
}

output "user_arn" {
  value       = module.ses_user.user_arn
  description = "The ARN assigned by AWS for this user."
}

output "user_unique_id" {
  value       = module.ses_user.user_unique_id
  description = "The unique ID assigned by AWS."
}

output "ses_group_name" {
  value       = local.ses_group_name
  description = "The IAM group name"
}

output "secret_access_key" {
  sensitive   = true
  value       = module.ses_user.secret_access_key
  description = "The IAM secret for usage with SES API."
}

output "ses_smtp_password" {
  sensitive   = true
  value       = module.ses_user.ses_smtp_password_v4
  description = "The SMTP password derived from the IAM secret key."
}

output "access_key_id" {
  value       = module.ses_user.access_key_id
  description = "The SMTP username (IAM access key ID)."
}

output "smtp_secret_arn" {
  value       = try(aws_secretsmanager_secret.smtp[0].arn, null)
  description = "ARN of the Secrets Manager secret containing SMTP credentials."
}

output "smtp_secret_name" {
  value       = try(aws_secretsmanager_secret.smtp[0].name, null)
  description = "Name of the Secrets Manager secret containing SMTP credentials."
}

output "additional_ses_users" {
  description = "Additional SES users and the Secrets Manager locations of their SMTP credentials."
  value = {
    for user_name in var.additional_ses_users : user_name => {
      user_name        = try(aws_iam_user.additional_ses_user[user_name].name, null)
      user_arn         = try(aws_iam_user.additional_ses_user[user_name].arn, null)
      access_key_id    = try(aws_iam_access_key.additional_ses_user[user_name].id, null)
      smtp_secret_arn  = try(aws_secretsmanager_secret.additional_smtp[user_name].arn, null)
      smtp_secret_name = try(aws_secretsmanager_secret.additional_smtp[user_name].name, null)
    }
  }
}
