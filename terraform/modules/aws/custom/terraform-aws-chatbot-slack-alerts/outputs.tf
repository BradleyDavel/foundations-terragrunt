output "chatbot_slack_channel_configuration_arn" {
  value       = try(aws_chatbot_slack_channel_configuration.slack[0].chat_configuration_arn, null)
  description = "AWS Chatbot Slack channel configuration ARN."
}

output "chatbot_iam_role_arn" {
  value       = local.chatbot_role_arn
  description = "IAM role ARN used by AWS Chatbot."
}
