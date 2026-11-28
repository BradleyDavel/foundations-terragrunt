output "enabled" {
  description = "Whether this module is enabled"
  value       = local.enabled
}

output "arn" {
  description = "ARN of the IAM OIDC provider"
  value       = one(aws_iam_openid_connect_provider.this[*].arn)
}

output "url" {
  description = "Issuer URL of the IAM OIDC provider"
  value       = one(aws_iam_openid_connect_provider.this[*].url)
}

output "tags" {
  description = "Tags applied to the IAM OIDC provider"
  value       = one(aws_iam_openid_connect_provider.this[*].tags)
}