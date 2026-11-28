locals {
  enabled                  = var.enabled
  create_chatbot_role      = local.enabled && var.chatbot_iam_role_arn == null
  chatbot_role_name        = coalesce(var.chatbot_role_name, "${var.name}-chatbot")
  chatbot_role_arn         = local.create_chatbot_role ? aws_iam_role.chatbot[0].arn : var.chatbot_iam_role_arn
  chatbot_role_policy_arns = local.create_chatbot_role ? toset(var.chatbot_role_policy_arns) : toset([])
}

data "aws_iam_policy_document" "chatbot_assume_role" {
  count = local.create_chatbot_role ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["chatbot.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "chatbot" {
  count = local.create_chatbot_role ? 1 : 0

  name               = local.chatbot_role_name
  assume_role_policy = data.aws_iam_policy_document.chatbot_assume_role[0].json
  tags               = var.tags
}

resource "aws_iam_role_policy_attachment" "chatbot" {
  for_each = local.chatbot_role_policy_arns

  role       = aws_iam_role.chatbot[0].name
  policy_arn = each.value
}

resource "aws_chatbot_slack_channel_configuration" "slack" {
  count = local.enabled ? 1 : 0

  configuration_name          = var.name
  iam_role_arn                = local.chatbot_role_arn
  slack_channel_id            = var.slack_channel_id
  slack_team_id               = var.slack_team_id
  sns_topic_arns              = var.sns_topic_arns
  guardrail_policy_arns       = var.guardrail_policy_arns
  logging_level               = var.logging_level
  user_authorization_required = var.user_authorization_required
  tags                        = var.tags
}
