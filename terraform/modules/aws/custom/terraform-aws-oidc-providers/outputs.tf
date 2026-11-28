output "arns" {
  description = "Map of logical name => OIDC provider ARN."
  value       = { for k, v in aws_iam_openid_connect_provider.this : k => v.arn }
}

output "urls" {
  description = "Map of logical name => OIDC provider URL."
  value       = { for k, v in aws_iam_openid_connect_provider.this : k => v.url }
}
