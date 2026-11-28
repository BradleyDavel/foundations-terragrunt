data "aws_caller_identity" "current" {}

locals {
  enabled                   = var.enabled
  source_account_id         = coalesce(var.source_account_id, data.aws_caller_identity.current.account_id)
  create_sns_topic          = local.enabled && var.create_sns_topic
  sns_topic_name            = coalesce(var.sns_topic_name, var.name)
  sns_topic_arn             = local.create_sns_topic ? aws_sns_topic.default[0].arn : var.sns_topic_arn
  manage_sns_topic_policy   = local.enabled && (var.create_sns_topic || var.manage_sns_topic_policy)
  anomaly_subscription_name = coalesce(var.anomaly_subscription_name, var.name)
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
    sid       = "AWSAnomalyDetectionSNSPublishingPermissions"
    actions   = ["SNS:Publish"]
    resources = [local.sns_topic_arn]

    principals {
      type        = "Service"
      identifiers = ["costalerts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.source_account_id]
    }
  }
}

resource "aws_sns_topic_policy" "cost_anomaly_detection" {
  count = local.manage_sns_topic_policy ? 1 : 0

  arn    = local.sns_topic_arn
  policy = data.aws_iam_policy_document.sns_topic_policy[0].json
}

resource "aws_ce_anomaly_subscription" "slack" {
  count = local.enabled && var.create_anomaly_subscription ? 1 : 0

  name             = local.anomaly_subscription_name
  frequency        = var.notification_frequency
  monitor_arn_list = var.monitor_arn_list
  tags             = var.tags

  threshold_expression {
    dynamic "dimension" {
      for_each = var.anomaly_threshold_percentage == null ? [var.anomaly_threshold] : []
      content {
        key           = "ANOMALY_TOTAL_IMPACT_ABSOLUTE"
        match_options = ["GREATER_THAN_OR_EQUAL"]
        values        = [tostring(dimension.value)]
      }
    }

    # With a percentage threshold, an anomaly must meet both thresholds.
    dynamic "and" {
      for_each = var.anomaly_threshold_percentage == null ? {} : {
        ANOMALY_TOTAL_IMPACT_ABSOLUTE   = var.anomaly_threshold
        ANOMALY_TOTAL_IMPACT_PERCENTAGE = var.anomaly_threshold_percentage
      }
      content {
        dimension {
          key           = and.key
          match_options = ["GREATER_THAN_OR_EQUAL"]
          values        = [tostring(and.value)]
        }
      }
    }
  }

  subscriber {
    type    = "SNS"
    address = local.sns_topic_arn
  }

  depends_on = [aws_sns_topic_policy.cost_anomaly_detection]
}
