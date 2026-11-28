# Opt-in retry policy for asynchronous Lambda invocations, including both scheduling paths.
# Null defaults preserve AWS behavior; set maximum_retry_attempts = 0 for non-idempotent jobs.

locals {
  event_invoke_config_enabled = local.enabled && (
    var.maximum_retry_attempts != null || var.maximum_event_age_in_seconds != null
  )
}

resource "aws_lambda_function_event_invoke_config" "this" {
  count = local.event_invoke_config_enabled ? 1 : 0

  function_name = aws_lambda_function.this[0].function_name

  # Left null unless the caller sets them, so an unset value keeps the AWS
  # default rather than this module inventing one.
  maximum_retry_attempts       = var.maximum_retry_attempts
  maximum_event_age_in_seconds = var.maximum_event_age_in_seconds
}
