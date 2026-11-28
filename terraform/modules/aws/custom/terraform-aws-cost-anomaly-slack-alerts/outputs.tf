output "sns_topic_arn" {
  value       = local.sns_topic_arn
  description = "SNS topic ARN used for Cost Anomaly Detection notifications."
}

output "sns_topic_name" {
  value       = try(aws_sns_topic.default[0].name, null)
  description = "Created SNS topic name."
}

output "anomaly_subscription_arn" {
  value       = try(aws_ce_anomaly_subscription.slack[0].arn, null)
  description = "Cost Anomaly Detection subscription ARN."
}
