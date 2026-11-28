variable "domain" {
  description = "The domain to create the SES identity for."
  type        = string
}

variable "zone_id" {
  type        = string
  description = "Route53 parent zone ID. If provided (not empty), the module will create Route53 DNS records used for verification"
  default     = ""
}

variable "verify_domain" {
  type        = bool
  description = "If provided the module will create Route53 DNS records used for domain verification."
  default     = false
}

variable "verify_dkim" {
  type        = bool
  description = "If provided the module will create Route53 DNS records used for DKIM verification."
  default     = false
}

variable "create_spf_record" {
  type        = bool
  description = "If provided the module will create an SPF record for `domain`."
  default     = false
}

variable "custom_from_subdomain" {
  type        = list(string)
  description = "If provided the module will create a custom subdomain for the `From` address."
  default     = []
  nullable    = false

  validation {
    condition     = length(var.custom_from_subdomain) <= 1
    error_message = "Only one custom_from_subdomain is allowed."
  }

  validation {
    condition     = length(var.custom_from_subdomain) > 0 ? can(regex("^[a-zA-Z0-9-]+$", var.custom_from_subdomain[0])) : true
    error_message = "The custom_from_subdomain must be a valid subdomain."
  }
}

variable "custom_from_behavior_on_mx_failure" {
  type        = string
  description = "The behaviour of the custom_from_subdomain when the MX record is not found. Defaults to `UseDefaultValue`."
  default     = "UseDefaultValue"

  validation {
    condition     = contains(["UseDefaultValue", "RejectMessage"], var.custom_from_behavior_on_mx_failure)
    error_message = "The custom_from_behavior_on_mx_failure must be `UseDefaultValue` or `RejectMessage`."
  }
}

variable "custom_from_dns_record_enabled" {
  type        = bool
  description = "If enabled the module will create a Route53 DNS record for the `From` address subdomain."
  default     = true
}

variable "iam_permissions" {
  type        = list(string)
  description = "Specifies permissions for the IAM user."
  default     = ["ses:SendRawEmail"]
}

variable "iam_allowed_resources" {
  type        = list(string)
  description = "Specifies resource ARNs that are enabled for `var.iam_permissions`. Wildcards are acceptable."
  default     = []
}

variable "iam_access_key_max_age" {
  type        = number
  description = "Maximum age of IAM access key (seconds). Defaults to 30 days. Set to 0 to disable expiration."
  default     = 2592000

  validation {
    condition     = var.iam_access_key_max_age >= 0
    error_message = "The iam_access_key_max_age must be 0 (disabled) or greater."
  }
}

variable "ses_group_enabled" {
  type        = bool
  description = "Creates a group with permission to send emails from SES domain"
  default     = true
}

variable "ses_group_name" {
  type        = string
  description = "The name of the IAM group to create. If empty the module will calculate name from a context (recommended)."
  default     = ""
}

variable "ses_group_path" {
  type        = string
  description = "The IAM Path of the group to create"
  default     = "/"
}

variable "ses_user_enabled" {
  type        = bool
  description = "Creates user with permission to send emails from SES domain"
  default     = true
}

variable "additional_ses_users" {
  type        = set(string)
  description = "Additional named IAM users to create with SES sending permissions and SMTP credentials."
  default     = []

  validation {
    condition = alltrue([
      for user_name in var.additional_ses_users :
      length(user_name) >= 1 && length(user_name) <= 64 && can(regex("^[a-zA-Z0-9+=,.@_-]+$", user_name))
    ])
    error_message = "additional_ses_users entries must be valid IAM user names between 1 and 64 characters."
  }
}

variable "additional_ses_users_with_direct_sms" {
  type        = set(string)
  description = "Additional SES users that may publish direct SMS messages with SNS. Each name must also be present in additional_ses_users."
  default     = []

  validation {
    condition = alltrue([
      for user_name in var.additional_ses_users_with_direct_sms :
      length(user_name) >= 1 && length(user_name) <= 64 && can(regex("^[a-zA-Z0-9+=,.@_-]+$", user_name))
    ])
    error_message = "additional_ses_users_with_direct_sms entries must be valid IAM user names between 1 and 64 characters."
  }
}

# =============================================================================
# SMTP Credentials
# =============================================================================

variable "smtp_secret_enabled" {
  type        = bool
  default     = true
  description = "Whether to store SES SMTP credentials in AWS Secrets Manager. Requires ses_user_enabled = true."
}

variable "smtp_secret_name" {
  type        = string
  default     = null
  description = "Custom name for the Secrets Manager secret. If null, defaults to '<module-id>-smtp'."
}

variable "smtp_secret_recovery_window_in_days" {
  type        = number
  default     = 0
  description = "Days to retain the SMTP secret after deletion before permanent removal. 0 = immediate deletion."
}
variable "aws_region" {
  description = "AWS region for provider configuration."
  type        = string
  default     = "eu-west-2"
}

variable "aws_profile" {
  description = "AWS profile for provider configuration."
  type        = string
  default     = null
}
variable "email_identity" {
  type        = string
  description = "The email identity to create in SES. Leave empty to skip."
  default     = ""
}
