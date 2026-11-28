output "broker_id" {
  value       = try(aws_mq_broker.default[0].id, null)
  description = "The unique ID of the MQ broker."
}

output "broker_arn" {
  value       = try(aws_mq_broker.default[0].arn, null)
  description = "The ARN of the MQ broker."
}

output "broker_name" {
  value       = try(aws_mq_broker.default[0].broker_name, null)
  description = "The name of the MQ broker."
}

output "primary_endpoint" {
  value       = try(aws_mq_broker.default[0].instances[0].endpoints[0], null)
  description = "The primary broker endpoint URL (amqps:// for RabbitMQ, ssl:// for ActiveMQ)."
}

output "console_url" {
  value       = try(aws_mq_broker.default[0].instances[0].console_url, null)
  description = "The URL of the broker's web console."
}

output "security_group_id" {
  value       = try(module.security_group.id, null)
  description = "The ID of the broker security group."
}

output "admin_username" {
  value       = "admin"
  description = "The admin username for the broker."
}

output "admin_password" {
  sensitive   = true
  value       = try(random_password.admin[0].result, null)
  description = "The generated admin password for the broker."
}

output "ssm_parameter_username" {
  value       = try(aws_ssm_parameter.username[0].name, null)
  description = "SSM parameter name storing the broker username."
}

output "ssm_parameter_password" {
  value       = try(aws_ssm_parameter.password[0].name, null)
  description = "SSM parameter name storing the broker password."
}

output "ssm_parameter_endpoint" {
  value       = try(aws_ssm_parameter.endpoint[0].name, null)
  description = "SSM parameter name storing the broker endpoint."
}

output "secret_arn" {
  value       = try(aws_secretsmanager_secret.mq[0].arn, null)
  description = "ARN of the Secrets Manager secret containing broker credentials."
}

output "secret_name" {
  value       = try(aws_secretsmanager_secret.mq[0].name, null)
  description = "Name of the Secrets Manager secret containing broker credentials."
}
