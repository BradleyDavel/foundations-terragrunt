variable "enabled" {
  type        = bool
  default     = true
  description = "Set to false to prevent this module from creating resources."
}

variable "name" {
  type        = string
  description = "Base name used for the SNS topic and budget name prefix."
}

variable "source_account_id" {
  type        = string
  default     = null
  description = "AWS account ID for Budgets and SNS SourceAccount conditions. Defaults to the current caller account."
}

variable "create_sns_topic" {
  type        = bool
  default     = true
  description = "Whether to create the SNS topic for AWS Budgets notifications."
}

variable "sns_topic_name" {
  type        = string
  default     = null
  description = "Optional explicit SNS topic name. Defaults to name."
}

variable "sns_topic_display_name" {
  type        = string
  default     = null
  description = "Optional SNS topic display name."
}

variable "sns_topic_kms_master_key_id" {
  type        = string
  default     = null
  description = "Optional KMS key ID/ARN/alias for SNS server-side encryption. Leave null for an unencrypted topic; AWS Budgets requires extra KMS permissions for encrypted topics."
}

variable "sns_topic_arn" {
  type        = string
  default     = null
  description = "Existing SNS topic ARN to use when create_sns_topic is false."
}

variable "manage_sns_topic_policy" {
  type        = bool
  default     = false
  description = "Whether to replace the SNS topic access policy with one that permits AWS Budgets publishing when using an external topic. Created topics always get this policy."
}

variable "budgets" {
  type = map(object({
    enabled           = optional(bool, true)
    limit_amount      = string
    limit_unit        = optional(string, "USD")
    time_unit         = string
    budget_type       = optional(string, "COST")
    cost_metric       = optional(string, "UnblendedCost")
    notification_type = optional(string, "ACTUAL")
    threshold         = optional(number, 100)
    threshold_type    = optional(string, "PERCENTAGE")
    dimension_filters = optional(list(object({
      key           = string
      values        = list(string)
      match_options = optional(list(string), ["EQUALS"])
    })), [])
    notifications = optional(list(object({
      notification_type   = string
      threshold           = number
      threshold_type      = optional(string, "PERCENTAGE")
      comparison_operator = optional(string, "GREATER_THAN")
    })), [])
    iam_action = optional(object({
      policy_name       = string
      policy_document   = string
      role_name_regex   = string
      threshold         = optional(number, 100)
      threshold_type    = optional(string, "PERCENTAGE")
      notification_type = optional(string, "ACTUAL")
      approval_model    = optional(string, "AUTOMATIC")
    }))
  }))
  default     = {}
  description = "Budget definitions to create. AWS Budgets supports recurring DAILY, MONTHLY, QUARTERLY, and ANNUALLY periods; recurring WEEKLY budgets are not supported by AWS Budgets. notifications, when set, replaces the single notification_type/threshold/threshold_type alert. iam_action attaches policy_document, as a customer managed policy, to every IAM role whose name matches role_name_regex once the budget crosses the action threshold."

  validation {
    condition = alltrue([
      for budget in values(var.budgets) : contains(["DAILY", "MONTHLY", "QUARTERLY", "ANNUALLY"], budget.time_unit)
    ])
    error_message = "Budget time_unit must be one of DAILY, MONTHLY, QUARTERLY, or ANNUALLY. AWS Budgets does not support recurring WEEKLY budgets."
  }

  validation {
    condition = alltrue([
      for budget in values(var.budgets) : contains(["COST", "USAGE", "RI_UTILIZATION", "RI_COVERAGE", "SAVINGS_PLANS_UTILIZATION", "SAVINGS_PLANS_COVERAGE"], try(budget.budget_type, "COST"))
    ])
    error_message = "budget_type must be a valid AWS Budgets budget type."
  }

  validation {
    condition = alltrue([
      for budget in values(var.budgets) : contains(["ACTUAL", "FORECASTED"], try(budget.notification_type, "ACTUAL"))
    ])
    error_message = "notification_type must be ACTUAL or FORECASTED."
  }

  validation {
    condition = alltrue([
      for budget in values(var.budgets) : contains(["PERCENTAGE", "ABSOLUTE_VALUE"], try(budget.threshold_type, "PERCENTAGE"))
    ])
    error_message = "threshold_type must be PERCENTAGE or ABSOLUTE_VALUE."
  }

  validation {
    condition = alltrue(flatten([
      for budget in values(var.budgets) : [
        for filter in try(budget.dimension_filters, []) : length(filter.values) > 0
      ]
    ]))
    error_message = "Each dimension filter must include at least one value."
  }

  validation {
    condition = alltrue(flatten([
      for budget in values(var.budgets) : [
        for notification in try(budget.notifications, []) :
        contains(["ACTUAL", "FORECASTED"], notification.notification_type) && contains(["PERCENTAGE", "ABSOLUTE_VALUE"], notification.threshold_type)
      ]
    ]))
    error_message = "Each entry in notifications must have notification_type ACTUAL or FORECASTED and threshold_type PERCENTAGE or ABSOLUTE_VALUE."
  }

  validation {
    condition = alltrue([
      for budget in values(var.budgets) : try(budget.iam_action, null) == null ? true : (
        contains(["ACTUAL", "FORECASTED"], budget.iam_action.notification_type) &&
        contains(["PERCENTAGE", "ABSOLUTE_VALUE"], budget.iam_action.threshold_type) &&
        contains(["AUTOMATIC", "MANUAL"], budget.iam_action.approval_model)
      )
    ])
    error_message = "iam_action needs notification_type ACTUAL or FORECASTED, threshold_type PERCENTAGE or ABSOLUTE_VALUE and approval_model AUTOMATIC or MANUAL."
  }
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to created resources that support tags."
}
