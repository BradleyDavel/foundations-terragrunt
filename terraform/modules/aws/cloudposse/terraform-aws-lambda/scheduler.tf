# Optional timezone-aware EventBridge schedules with separate input payloads.
# Enabled only when scheduler_schedules is non-empty; legacy schedules remain supported.

locals {
  scheduler_enabled = local.enabled && var.scheduler_enabled && length(var.scheduler_schedules) > 0
  scheduler_map     = { for s in var.scheduler_schedules : s.name => s }
}

data "aws_iam_policy_document" "scheduler_assume_role" {
  count = local.scheduler_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["scheduler.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "scheduler" {
  count              = local.scheduler_enabled ? 1 : 0
  name               = "${var.function_name}-${local.region_name}-scheduler"
  assume_role_policy = data.aws_iam_policy_document.scheduler_assume_role[0].json
  tags               = module.this.tags
}

data "aws_iam_policy_document" "scheduler_invoke" {
  count = local.scheduler_enabled ? 1 : 0

  statement {
    actions   = ["lambda:InvokeFunction"]
    resources = [aws_lambda_function.this[0].arn, "${aws_lambda_function.this[0].arn}:*"]
  }
}

resource "aws_iam_role_policy" "scheduler" {
  count  = local.scheduler_enabled ? 1 : 0
  name   = "${var.function_name}-scheduler-invoke"
  role   = aws_iam_role.scheduler[0].id
  policy = data.aws_iam_policy_document.scheduler_invoke[0].json
}

resource "aws_scheduler_schedule" "this" {
  for_each = local.scheduler_enabled ? local.scheduler_map : {}

  name                         = each.value.name
  schedule_expression          = each.value.schedule_expression
  schedule_expression_timezone = var.schedule_timezone

  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = aws_lambda_function.this[0].arn
    role_arn = aws_iam_role.scheduler[0].arn
    input    = each.value.input

    # Emit retry_policy only when configured; otherwise Scheduler uses AWS defaults.
    # Set maximum_retry_attempts = 0 to prevent repeated execution of non-idempotent jobs.
    dynamic "retry_policy" {
      for_each = (
        each.value.maximum_retry_attempts != null ||
        each.value.maximum_event_age_in_seconds != null
      ) ? [1] : []

      content {
        maximum_retry_attempts       = each.value.maximum_retry_attempts
        maximum_event_age_in_seconds = each.value.maximum_event_age_in_seconds
      }
    }
  }
}

# Belt-and-suspenders: Scheduler invokes via the assumed role's IAM policy, but a
# resource-based permission is included in case the account enforces it.
resource "aws_lambda_permission" "allow_scheduler" {
  count = local.scheduler_enabled ? 1 : 0

  statement_id  = "AllowExecutionFromScheduler"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this[0].function_name
  principal     = "scheduler.amazonaws.com"
}
