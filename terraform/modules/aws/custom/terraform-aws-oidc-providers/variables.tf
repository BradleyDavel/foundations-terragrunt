variable "issuers" {
  type        = map(string)
  description = "Map of logical name => OIDC issuer URL. Each entry creates one aws_iam_openid_connect_provider."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to all OIDC provider resources."
}
