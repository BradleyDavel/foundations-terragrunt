variable "architectures" {
  type        = list(string)
  description = <<EOF
    Instruction set architecture for your Lambda function. Valid values are ["x86_64"] and ["arm64"].
    Default is ["x86_64"]. Removing this attribute, function's architecture stay the same.
  EOF
  default     = null
}

variable "cloudwatch_lambda_insights_enabled" {
  type        = bool
  description = "Enable CloudWatch Lambda Insights for the Lambda Function."
  default     = false
}

variable "cloudwatch_logs_retention_in_days" {
  type        = number
  description = <<EOF
  Specifies the number of days you want to retain log events in the specified log group. Possible values are:
  1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 3653, and 0. If you select 0, the events in the
  log group are always retained and never expire.
  EOF
  default     = null
}

variable "cloudwatch_logs_kms_key_arn" {
  type        = string
  description = "The ARN of the KMS Key to use when encrypting log data."
  default     = null
}

variable "description" {
  type        = string
  description = "Description of what the Lambda Function does."
  default     = null
}

variable "lambda_environment" {
  type = object({
    variables = map(string)
  })
  description = "Environment (e.g. env variables) configuration for the Lambda function enable you to dynamically pass settings to your function code and libraries."
  default     = null
}

variable "ephemeral_storage_size" {
  type        = number
  description = <<EOF
  The size of the Lambda function Ephemeral storage (/tmp) represented in MB.
  The minimum supported ephemeral_storage value defaults to 512MB and the maximum supported value is 10240MB.
  EOF
  default     = null
}

variable "filename" {
  type        = string
  description = "The path to the function's deployment package within the local filesystem. If defined, The s3_-prefixed options and image_uri cannot be used."
  default     = null
}

variable "function_name" {
  type        = string
  description = "Unique name for the Lambda Function."
}

variable "handler" {
  type        = string
  description = "The function entrypoint in your code."
  default     = null
}

variable "image_config" {
  type        = any
  description = <<EOF
  The Lambda OCI [image configurations](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function#image_config)
  block with three (optional) arguments:
  - *entry_point* - The ENTRYPOINT for the docker image (type `list(string)`).
  - *command* - The CMD for the docker image (type `list(string)`).
  - *working_directory* - The working directory for the docker image (type `string`).
  EOF
  default     = {}
}

variable "image_uri" {
  type        = string
  description = "The ECR image URI containing the function's deployment package. Conflicts with filename, s3_bucket, s3_key, and s3_object_version."
  default     = null
}

variable "kms_key_arn" {
  type        = string
  description = <<EOF
  Amazon Resource Name (ARN) of the AWS Key Management Service (KMS) key that is used to encrypt environment variables.
  If this configuration is not provided when environment variables are in use, AWS Lambda uses a default service key.
  If this configuration is provided when environment variables are not in use, the AWS Lambda API does not save this
  configuration and Terraform will show a perpetual difference of adding the key. To fix the perpetual difference,
  remove this configuration.
  EOF
  default     = ""
}

variable "lambda_at_edge_enabled" {
  type        = bool
  description = "Enable Lambda@Edge for your Node.js or Python functions. The required trust relationship and publishing of function versions will be configured in this module."
  default     = false
}

variable "layers" {
  type        = list(string)
  description = "List of Lambda Layer Version ARNs (maximum of 5) to attach to the Lambda Function."
  default     = []
}

variable "memory_size" {
  type        = number
  description = "Amount of memory in MB the Lambda Function can use at runtime."
  default     = 128
}

variable "package_type" {
  type        = string
  description = "The Lambda deployment package type. Valid values are Zip and Image."
  default     = "Zip"
}

variable "permissions_boundary" {
  type        = string
  default     = ""
  description = "ARN of the policy that is used to set the permissions boundary for the role"
}

variable "publish" {
  type        = bool
  description = "Whether to publish creation/change as new Lambda Function Version."
  default     = false
}

variable "reserved_concurrent_executions" {
  type        = number
  description = "The amount of reserved concurrent executions for this lambda function. A value of 0 disables lambda from being triggered and -1 removes any concurrency limitations."
  default     = -1
}

variable "role_name" {
  type        = string
  description = "The rolename used for the Lambda Function. If not provided, a default role name will be used."
  default     = null
}

variable "runtime" {
  type        = string
  description = "The runtime environment for the Lambda function you are uploading."
  default     = null
}

variable "s3_bucket" {
  type        = string
  description = <<EOF
  The S3 bucket location containing the function's deployment package. Conflicts with filename and image_uri.
  This bucket must reside in the same AWS region where you are creating the Lambda function.
  EOF
  default     = null
}

variable "s3_key" {
  type        = string
  description = "The S3 key of an object containing the function's deployment package. Conflicts with filename and image_uri."
  default     = null
}

variable "s3_object_version" {
  type        = string
  description = "The object version containing the function's deployment package. Conflicts with filename and image_uri."
  default     = null
}

variable "source_code_hash" {
  type        = string
  description = <<EOF
  Used to trigger updates. Must be set to a base64-encoded SHA256 hash of the package file specified with either
  filename or s3_key. The usual way to set this is filebase64sha256('file.zip') where 'file.zip' is the local filename
  of the lambda function source archive.
  EOF
  default     = ""
}

variable "ssm_parameter_names" {
  type        = list(string)
  description = <<EOF
  List of AWS Systems Manager Parameter Store parameter names. The IAM role of this Lambda function will be enhanced
  with read permissions for those parameters. Parameters must start with a forward slash and can be encrypted with the
  default KMS key.
  EOF
  default     = null
}

variable "timeout" {
  type        = number
  description = "The amount of time the Lambda Function has to run in seconds."
  default     = 3
}

variable "tracing_config_mode" {
  type        = string
  description = "Tracing config mode of the Lambda function. Can be either PassThrough or Active."
  default     = null
}

variable "vpc_config" {
  type = object({
    security_group_ids = list(string)
    subnet_ids         = list(string)
  })
  description = <<EOF
  Provide this to allow your function to access your VPC (if both 'subnet_ids' and 'security_group_ids' are empty then
  vpc_config is considered to be empty or unset, see https://docs.aws.amazon.com/lambda/latest/dg/vpc.html for details).
  EOF
  default     = null
}

variable "custom_iam_policy_arns" {
  type        = set(string)
  description = "ARNs of custom policies to be attached to the lambda role"
  default     = []
}

variable "dead_letter_config_target_arn" {
  type        = string
  description = <<EOF
  ARN of an SNS topic or SQS queue to notify when an invocation fails. If this option is used, the function's IAM role
  must be granted suitable access to write to the target object, which means allowing either the sns:Publish or
  sqs:SendMessage action on this ARN, depending on which service is targeted."
  EOF
  default     = null
}

variable "iam_policy_description" {
  type        = string
  description = "Description of the IAM policy for the Lambda IAM role"
  default     = "Provides minimum SSM read permissions."
}

variable "inline_iam_policy" {
  type        = string
  description = "Inline policy document (JSON) to attach to the lambda role"
  default     = null
}

variable "invoke_function_permissions" {
  type = list(object({
    principal  = string
    source_arn = string
  }))
  description = "Defines which external source(s) can invoke this function (action 'lambda:InvokeFunction'). Attributes map to those of https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_permission. NOTE: to keep things simple, we only expose a subset of said attributes. If a more complex configuration is needed, declare the necessary lambda permissions outside of this module"
  default     = []
}
#added for eventbridge
variable "schedule_enabled" {
  type        = bool
  description = "Whether to create an EventBridge schedule to invoke the Lambda."
  default     = false
}

variable "schedule_expression" {
  type        = string
  description = "EventBridge schedule expression. Example: rate(60 minutes) or cron(0 * * * ? *)."
  default     = "rate(60 minutes)"
}

variable "schedule_name" {
  type        = string
  description = "Optional override for the EventBridge rule name. Defaults to <function_name>-schedule."
  default     = null
}

variable "schedule_description" {
  type        = string
  description = "Description for the EventBridge rule."
  default     = null
}

variable "schedule_input" {
  type        = string
  description = "Optional JSON string passed as the event payload to the Lambda on each invocation."
  default     = null
}

# ── EventBridge Scheduler (timezone-aware, multi-schedule) — see scheduler.tf ──
variable "scheduler_enabled" {
  type        = bool
  description = "Use AWS EventBridge Scheduler (timezone-aware) instead of the legacy CloudWatch Event Rule. Active only when scheduler_schedules is also non-empty."
  default     = false
}

variable "schedule_timezone" {
  type        = string
  description = "IANA timezone for the EventBridge Scheduler schedules, e.g. \"Europe/London\" (handles BST/GMT automatically)."
  default     = "UTC"
}

variable "scheduler_schedules" {
  type = list(object({
    name                = string
    schedule_expression = string
    input               = optional(string)

    # Omitting both settings uses Scheduler defaults: 185 retries over 24 hours.
    # Set maximum_retry_attempts = 0 to disable retries.
    maximum_retry_attempts       = optional(number)
    maximum_event_age_in_seconds = optional(number)
  }))
  description = "EventBridge Scheduler schedules targeting this Lambda. Each runs in schedule_timezone with an optional JSON input payload. Scheduler cron is 6-field: cron(min hour day-of-month month day-of-week year). Optionally set maximum_retry_attempts / maximum_event_age_in_seconds per schedule; omit both to keep the AWS defaults (185 attempts over 24h)."
  default     = []
}

# -----------------
# Asynchronous invocation retries (see event-invoke-config.tf)
# -----------------
variable "maximum_retry_attempts" {
  type        = number
  description = "Retries AWS performs when an ASYNCHRONOUS invocation fails (0-2). Null leaves the AWS default of 2 and creates no event-invoke-config resource. Set to 0 for jobs with non-idempotent side effects, where a retry would duplicate work already done."
  default     = null

  validation {
    condition     = var.maximum_retry_attempts == null || try(var.maximum_retry_attempts >= 0 && var.maximum_retry_attempts <= 2, false)
    error_message = "maximum_retry_attempts must be null, 0, 1 or 2."
  }
}

variable "maximum_event_age_in_seconds" {
  type        = number
  description = "How long AWS keeps retrying an ASYNCHRONOUS invocation (60-21600). Null leaves the AWS default of 21600 (6h) and creates no event-invoke-config resource."
  default     = null

  validation {
    condition     = var.maximum_event_age_in_seconds == null || try(var.maximum_event_age_in_seconds >= 60 && var.maximum_event_age_in_seconds <= 21600, false)
    error_message = "maximum_event_age_in_seconds must be null, or between 60 and 21600."
  }
}

# -----------------
# Managed Secrets Manager secrets (optional, toggled)
# -----------------
variable "secrets_enabled" {
  type        = bool
  description = "Toggle creation of the Secrets Manager secret(s) in `secrets`. When true (and `secrets` is non-empty) the module creates each secret and grants this Lambda's execution role read access to them."
  default     = false
}

variable "secrets" {
  type = list(object({
    name                    = string
    description             = optional(string, "Managed by the terraform-aws-lambda module")
    secret_string           = optional(string) # initial value; omit to create the secret EMPTY and populate it out-of-band
    kms_key_id              = optional(string) # null => the account's default aws/secretsmanager key
    recovery_window_in_days = optional(number, 0)
  }))
  description = <<-EOT
    Secrets to create when `secrets_enabled` is true. Each entry becomes an
    aws_secretsmanager_secret; the execution role is granted GetSecretValue on
    all of them (plus kms:Decrypt via Secrets Manager). If `secret_string` is
    set an initial version is seeded, otherwise the secret is created empty for
    you to populate (console / `aws secretsmanager put-secret-value` / rotation).
    Seeded values are ignored on subsequent applies, so out-of-band rotation is
    never clobbered — prefer creating empty for anything sensitive so the value
    never lands in the plan or state from committed HCL. `recovery_window_in_days`
    defaults to 0 (immediate delete on destroy; set 7–30 to keep a restore window).
  EOT
  default     = []
}
