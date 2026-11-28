output "arn" {
  description = "ARN of the lambda function"
  value       = local.enabled ? aws_lambda_function.this[0].arn : null
}

output "invoke_arn" {
  description = "Invoke ARN of the lambda function"
  value       = local.enabled ? aws_lambda_function.this[0].invoke_arn : null
}

output "qualified_arn" {
  description = "ARN identifying your Lambda Function Version (if versioning is enabled via publish = true)"
  value       = local.enabled ? aws_lambda_function.this[0].qualified_arn : null
}

output "function_name" {
  description = "Lambda function name"
  value       = local.enabled ? aws_lambda_function.this[0].function_name : null
}

output "role_name" {
  description = "Lambda IAM role name"
  value       = local.enabled ? aws_iam_role.this[0].name : null
}

output "role_arn" {
  description = "Lambda IAM role ARN"
  value       = local.enabled ? aws_iam_role.this[0].arn : null
}

output "cloudwatch_log_group_name" {
  description = "Name of Cloudwatch log group"
  value       = local.enabled ? module.cloudwatch_log_group.log_group_name : null
}
#added for eventbridge
output "schedule_rule_arn" {
  description = "ARN of the EventBridge schedule rule (if enabled)"
  value       = try(aws_cloudwatch_event_rule.schedule[0].arn, null)
}

output "schedule_rule_name" {
  description = "Name of the EventBridge schedule rule (if enabled)"
  value       = try(aws_cloudwatch_event_rule.schedule[0].name, null)
}

output "scheduler_schedule_arns" {
  description = "ARNs of the EventBridge Scheduler schedules (if scheduler_schedules is used)"
  value       = { for k, s in aws_scheduler_schedule.this : k => s.arn }
}

output "secret_arns" {
  description = "Map of created Secrets Manager secret name => ARN (when secrets_enabled)."
  value       = { for k, s in aws_secretsmanager_secret.this : k => s.arn }
}
