variable "url" {
  type        = string
  default     = "https://token.actions.githubusercontent.com"
  description = "OIDC issuer URL for the provider. For GitHub Actions this is usually https://token.actions.githubusercontent.com"
}

variable "client_id_list" {
  type        = list(string)
  default     = ["sts.amazonaws.com"]
  description = "List of client IDs (audiences) for the OIDC provider. For GitHub Actions on AWS this is typically sts.amazonaws.com"
}

variable "thumbprint_list" {
  type        = list(string)
  default     = null
  description = <<-EOT
    Optional list of server certificate thumbprints for the OIDC provider.
    Leave as null to allow AWS/IAM to retrieve the thumbprint automatically.
    Set explicitly only if you want to pin thumbprints yourself.
  EOT
}

variable "additional_resource_tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags to apply directly to the aws_iam_openid_connect_provider resource"
}