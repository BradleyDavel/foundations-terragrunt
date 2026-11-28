variable "enabled" {
  type        = bool
  default     = true
  description = "Set to false to prevent this module from creating resources."
}

variable "name" {
  type        = string
  description = "AWS Chatbot Slack channel configuration name."
}

variable "slack_team_id" {
  type        = string
  description = "Slack workspace/team ID authorized in AWS Chatbot/Amazon Q Developer in chat applications."
}

variable "slack_channel_id" {
  type        = string
  description = "Slack channel ID to receive alert notifications."
}

variable "sns_topic_arns" {
  type        = list(string)
  description = "SNS topic ARNs to attach to the AWS Chatbot Slack channel configuration."

  validation {
    condition     = length(var.sns_topic_arns) > 0
    error_message = "At least one SNS topic ARN is required."
  }
}

variable "chatbot_iam_role_arn" {
  type        = string
  default     = null
  description = "Existing IAM role ARN for AWS Chatbot to assume. If null, this module creates one."
}

variable "chatbot_role_name" {
  type        = string
  default     = null
  description = "Optional explicit IAM role name when the module creates the Chatbot role."
}

variable "chatbot_role_policy_arns" {
  type        = list(string)
  default     = []
  description = "Managed IAM policy ARNs to attach to the created Chatbot role for interactive commands. Notification-only configurations can leave this empty."
}

variable "guardrail_policy_arns" {
  type        = list(string)
  default     = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  description = "IAM policy ARNs applied as AWS Chatbot channel guardrails."
}

variable "logging_level" {
  type        = string
  default     = "ERROR"
  description = "AWS Chatbot logging level."

  validation {
    condition     = contains(["ERROR", "INFO", "NONE"], var.logging_level)
    error_message = "Allowed values: ERROR, INFO, NONE."
  }
}

variable "user_authorization_required" {
  type        = bool
  default     = false
  description = "Whether AWS Chatbot requires users to select their own IAM role before running commands."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to created resources that support tags."
}
