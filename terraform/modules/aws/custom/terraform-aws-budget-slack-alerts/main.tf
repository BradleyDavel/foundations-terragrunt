data "aws_caller_identity" "current" {}

locals {
  enabled                  = var.enabled
  source_account_id        = coalesce(var.source_account_id, data.aws_caller_identity.current.account_id)
  create_sns_topic         = local.enabled && var.create_sns_topic
  sns_topic_name           = coalesce(var.sns_topic_name, var.name)
  sns_topic_arn            = local.create_sns_topic ? aws_sns_topic.default[0].arn : var.sns_topic_arn
  manage_sns_topic_policy  = local.enabled && (var.create_sns_topic || var.manage_sns_topic_policy)
  enabled_budgets          = { for key, budget in var.budgets : key => budget if local.enabled && try(budget.enabled, true) }
  budget_dimension_filters = { for key, budget in local.enabled_budgets : key => try(budget.dimension_filters, []) }
  budget_notifications = {
    for key, budget in local.enabled_budgets : key => length(budget.notifications) > 0 ? budget.notifications : [{
      notification_type   = budget.notification_type
      threshold           = budget.threshold
      threshold_type      = budget.threshold_type
      comparison_operator = "GREATER_THAN"
    }]
  }
  budget_iam_actions = { for key, budget in local.enabled_budgets : key => budget.iam_action if budget.iam_action != null }
}

resource "aws_sns_topic" "default" {
  count = local.create_sns_topic ? 1 : 0

  name              = local.sns_topic_name
  display_name      = coalesce(var.sns_topic_display_name, local.sns_topic_name)
  kms_master_key_id = var.sns_topic_kms_master_key_id

  tags = var.tags
}

data "aws_iam_policy_document" "sns_topic_policy" {
  count = local.manage_sns_topic_policy ? 1 : 0

  statement {
    sid = "DefaultTopicOwnerPermissions"

    actions = [
      "SNS:AddPermission",
      "SNS:DeleteTopic",
      "SNS:GetTopicAttributes",
      "SNS:ListSubscriptionsByTopic",
      "SNS:Publish",
      "SNS:Receive",
      "SNS:RemovePermission",
      "SNS:SetTopicAttributes",
      "SNS:Subscribe",
    ]

    resources = [local.sns_topic_arn]

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"
      values   = [local.source_account_id]
    }
  }

  statement {
    sid       = "AWSBudgetsSNSPublishingPermissions"
    actions   = ["SNS:Publish"]
    resources = [local.sns_topic_arn]

    principals {
      type        = "Service"
      identifiers = ["budgets.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.source_account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = ["arn:aws:budgets::${local.source_account_id}:*"]
    }
  }
}

resource "aws_sns_topic_policy" "budgets" {
  count = local.manage_sns_topic_policy ? 1 : 0

  arn    = local.sns_topic_arn
  policy = data.aws_iam_policy_document.sns_topic_policy[0].json
}

resource "aws_budgets_budget" "default" {
  for_each = local.enabled_budgets

  name         = "${var.name}-${each.key}"
  account_id   = local.source_account_id
  budget_type  = try(each.value.budget_type, "COST")
  limit_amount = each.value.limit_amount
  limit_unit   = try(each.value.limit_unit, "USD")
  metrics      = [try(each.value.cost_metric, "UnblendedCost")]
  time_unit    = each.value.time_unit

  dynamic "filter_expression" {
    for_each = length(local.budget_dimension_filters[each.key]) == 0 ? [] : [local.budget_dimension_filters[each.key]]

    content {
      dynamic "and" {
        for_each = length(filter_expression.value) > 1 ? filter_expression.value : []

        content {
          dimensions {
            key           = and.value.key
            values        = and.value.values
            match_options = try(and.value.match_options, ["EQUALS"])
          }
        }
      }

      dynamic "dimensions" {
        for_each = length(filter_expression.value) == 1 ? filter_expression.value : []

        content {
          key           = dimensions.value.key
          values        = dimensions.value.values
          match_options = try(dimensions.value.match_options, ["EQUALS"])
        }
      }
    }
  }

  dynamic "notification" {
    for_each = local.budget_notifications[each.key]

    content {
      comparison_operator        = notification.value.comparison_operator
      notification_type          = notification.value.notification_type
      threshold                  = notification.value.threshold
      threshold_type             = notification.value.threshold_type
      subscriber_sns_topic_arns  = [local.sns_topic_arn]
      subscriber_email_addresses = []
    }
  }

  depends_on = [aws_sns_topic_policy.budgets]

  tags = merge(
    var.tags,
    {
      BudgetPeriod = each.value.time_unit
    }
  )
}

data "aws_iam_roles" "budget_action_targets" {
  for_each = local.budget_iam_actions

  name_regex = each.value.role_name_regex

  lifecycle {
    postcondition {
      condition     = length(self.names) > 0
      error_message = "Budget action ${each.key}: no IAM role matches ${each.value.role_name_regex}."
    }
  }
}

resource "aws_iam_policy" "budget_action" {
  for_each = local.budget_iam_actions

  name        = each.value.policy_name
  description = "Attached by AWS Budgets to the target roles when budget ${var.name}-${each.key} crosses its action threshold."
  policy      = each.value.policy_document

  tags = var.tags
}

data "aws_iam_policy_document" "budget_action_assume" {
  count = length(local.budget_iam_actions) > 0 ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["budgets.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.source_account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = ["arn:aws:budgets::${local.source_account_id}:budget/*"]
    }
  }
}

resource "aws_iam_role" "budget_action" {
  count = length(local.budget_iam_actions) > 0 ? 1 : 0

  name               = "${var.name}-budget-action"
  assume_role_policy = data.aws_iam_policy_document.budget_action_assume[0].json

  tags = var.tags
}

data "aws_iam_policy_document" "budget_action_permissions" {
  count = length(local.budget_iam_actions) > 0 ? 1 : 0

  dynamic "statement" {
    for_each = local.budget_iam_actions

    content {
      actions   = ["iam:AttachRolePolicy", "iam:DetachRolePolicy"]
      resources = sort(tolist(data.aws_iam_roles.budget_action_targets[statement.key].arns))

      condition {
        test     = "ArnEquals"
        variable = "iam:PolicyARN"
        values   = [aws_iam_policy.budget_action[statement.key].arn]
      }
    }
  }
}

resource "aws_iam_role_policy" "budget_action" {
  count = length(local.budget_iam_actions) > 0 ? 1 : 0

  name   = "apply-budget-action-policies"
  role   = aws_iam_role.budget_action[0].id
  policy = data.aws_iam_policy_document.budget_action_permissions[0].json
}

resource "aws_budgets_budget_action" "iam" {
  for_each = local.budget_iam_actions

  account_id         = local.source_account_id
  budget_name        = aws_budgets_budget.default[each.key].name
  action_type        = "APPLY_IAM_POLICY"
  approval_model     = each.value.approval_model
  notification_type  = each.value.notification_type
  execution_role_arn = aws_iam_role.budget_action[0].arn

  action_threshold {
    action_threshold_type  = each.value.threshold_type
    action_threshold_value = each.value.threshold
  }

  definition {
    iam_action_definition {
      policy_arn = aws_iam_policy.budget_action[each.key].arn
      roles      = sort(tolist(data.aws_iam_roles.budget_action_targets[each.key].names))
    }
  }

  subscriber {
    address           = local.sns_topic_arn
    subscription_type = "SNS"
  }

  depends_on = [aws_iam_role_policy.budget_action, aws_sns_topic_policy.budgets]

  tags = var.tags
}
