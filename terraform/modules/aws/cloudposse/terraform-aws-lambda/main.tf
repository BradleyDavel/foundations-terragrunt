locals {
  enabled            = module.this.enabled
  account_id         = local.enabled ? data.aws_caller_identity.this[0].account_id : null
  partition          = local.enabled ? data.aws_partition.this[0].partition : null
  region_name        = local.enabled ? data.aws_region.this[0].region : null
  schedule_rule_name = coalesce(var.schedule_name, "${var.function_name}-schedule")
}

module "cloudwatch_log_group" {
  source  = "cloudposse/cloudwatch-logs/aws"
  version = "0.6.6"

  enabled = module.this.enabled

  iam_role_enabled  = false
  kms_key_arn       = var.cloudwatch_logs_kms_key_arn
  retention_in_days = var.cloudwatch_logs_retention_in_days
  name              = "/aws/lambda/${var.function_name}"

  tags = module.this.tags
}

resource "aws_lambda_function" "this" {
  count = module.this.enabled ? 1 : 0

  architectures = var.architectures
  description   = var.description
  filename      = var.filename
  function_name = var.function_name
  # Image-based functions must NOT set handler/runtime/layers (AWS rejects them
  # with InvalidParameterValueException). Guard by package_type so Zip lambdas
  # are unaffected. Local patch — see README on the resource-hub/lambda configs.
  handler                        = var.package_type == "Image" ? null : var.handler
  image_uri                      = var.image_uri
  kms_key_arn                    = var.kms_key_arn
  layers                         = var.package_type == "Image" ? null : var.layers
  memory_size                    = var.memory_size
  package_type                   = var.package_type
  publish                        = var.publish
  reserved_concurrent_executions = var.reserved_concurrent_executions
  role                           = aws_iam_role.this[0].arn
  runtime                        = var.package_type == "Image" ? null : var.runtime
  s3_bucket                      = var.s3_bucket
  s3_key                         = var.s3_key
  s3_object_version              = var.s3_object_version
  source_code_hash               = var.source_code_hash
  tags                           = module.this.tags
  timeout                        = var.timeout

  dynamic "dead_letter_config" {
    for_each = try(length(var.dead_letter_config_target_arn), 0) > 0 ? [true] : []

    content {
      target_arn = var.dead_letter_config_target_arn
    }
  }

  dynamic "environment" {
    for_each = var.lambda_environment != null ? [var.lambda_environment] : []
    content {
      variables = environment.value.variables
    }
  }

  dynamic "image_config" {
    for_each = length(var.image_config) > 0 ? [true] : []
    content {
      command           = lookup(var.image_config, "command", null)
      entry_point       = lookup(var.image_config, "entry_point", null)
      working_directory = lookup(var.image_config, "working_directory", null)
    }
  }

  dynamic "tracing_config" {
    for_each = var.tracing_config_mode != null ? [true] : []
    content {
      mode = var.tracing_config_mode
    }
  }

  dynamic "vpc_config" {
    for_each = var.vpc_config != null ? [var.vpc_config] : []
    content {
      security_group_ids = vpc_config.value.security_group_ids
      subnet_ids         = vpc_config.value.subnet_ids
    }
  }

  dynamic "ephemeral_storage" {
    for_each = var.ephemeral_storage_size != null ? [var.ephemeral_storage_size] : []
    content {
      size = var.ephemeral_storage_size
    }
  }

  depends_on = [module.cloudwatch_log_group]

  # CI owns function code and out-of-band environment updates; ignore these to preserve deployments.
  # This local fork also ignores last_modified to avoid deployment-related diffs.
  lifecycle {
    ignore_changes = [
      filename,
      s3_bucket,
      s3_key,
      s3_object_version,
      source_code_hash,
      image_uri,
      last_modified,
      environment,
    ]
  }
}

data "aws_partition" "this" {
  count = local.enabled ? 1 : 0
}

data "aws_region" "this" {
  count = local.enabled ? 1 : 0
}

data "aws_caller_identity" "this" {
  count = local.enabled ? 1 : 0
}


resource "aws_cloudwatch_event_rule" "schedule" {
  count               = var.schedule_enabled ? 1 : 0
  name                = local.schedule_rule_name
  description         = coalesce(var.schedule_description, "Schedule trigger for ${var.function_name}")
  schedule_expression = var.schedule_expression
  state               = "ENABLED"
}

resource "aws_cloudwatch_event_target" "lambda" {
  count     = var.schedule_enabled ? 1 : 0
  rule      = aws_cloudwatch_event_rule.schedule[0].name
  target_id = "invoke-lambda"
  arn       = aws_lambda_function.this[0].arn

  # Optional payload
  input = var.schedule_input
}

resource "aws_lambda_permission" "allow_eventbridge" {
  count = var.schedule_enabled ? 1 : 0

  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this[0].function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.schedule[0].arn
}