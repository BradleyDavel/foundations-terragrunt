# See https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-swagger-extensions.html for additional 
# configuration information.
variable "openapi_config" {
  description = "The OpenAPI specification for the API"
  type        = any
  default     = {}
}

variable "endpoint_type" {
  type        = string
  description = "The type of the endpoint. One of - PUBLIC, PRIVATE, REGIONAL"
  default     = "REGIONAL"

  validation {
    condition     = contains(["EDGE", "REGIONAL", "PRIVATE"], var.endpoint_type)
    error_message = "Valid values for var: endpoint_type are (EDGE, REGIONAL, PRIVATE)."
  }
}

variable "vpc_endpoints" {
  type        = list(string)
  description = "List of VPC Endpoint IDs to attach to the API Gateway"
  default     = null
}

variable "logging_level" {
  type        = string
  description = "The logging level of the API. One of - OFF, INFO, ERROR"
  default     = "INFO"

  validation {
    condition     = contains(["OFF", "INFO", "ERROR"], var.logging_level)
    error_message = "Valid values for var: logging_level are (OFF, INFO, ERROR)."
  }
}

variable "retention_in_days" {
  type        = string
  default     = "30"
  description = "The number of days to retain logs for the API"
}

variable "metrics_enabled" {
  description = "A flag to indicate whether to enable metrics collection."
  type        = bool
  default     = false
}

variable "xray_tracing_enabled" {
  description = "A flag to indicate whether to enable X-Ray tracing."
  type        = bool
  default     = false
}

variable "data_trace_enabled" {
  description = "Whether data trace logging is enabled for this method, which effects the log entries pushed to Amazon CloudWatch Logs."
  type        = bool
  default     = false
}

variable "cache_enabled" {
  description = "Whether API Gateway stage and method caching is enabled."
  type        = bool
  default     = false
}

variable "cache_cluster_size" {
  description = "The API Gateway stage cache cluster size."
  type        = string
  default     = "0.5"
}

variable "cache_ttl_in_seconds" {
  description = "The time-to-live, in seconds, for cached API Gateway responses."
  type        = number
  default     = 300
}

variable "cache_data_encrypted" {
  description = "Whether API Gateway cache data is encrypted."
  type        = bool
  default     = true
}

variable "require_authorization_for_cache_control" {
  description = "Whether authorization is required for cache control requests."
  type        = bool
  default     = false
}

variable "unauthorized_cache_control_header_strategy" {
  description = "How API Gateway handles unauthorized cache-control headers."
  type        = string
  default     = "SUCCEED_WITH_RESPONSE_HEADER"

  validation {
    condition     = contains(["FAIL_WITH_403", "SUCCEED_WITH_RESPONSE_HEADER", "SUCCEED_WITHOUT_RESPONSE_HEADER"], var.unauthorized_cache_control_header_strategy)
    error_message = "Valid values for unauthorized_cache_control_header_strategy are FAIL_WITH_403, SUCCEED_WITH_RESPONSE_HEADER, or SUCCEED_WITHOUT_RESPONSE_HEADER."
  }
}

# See https://docs.aws.amazon.com/apigateway/latest/developerguide/set-up-logging.html for additional information
# on how to configure logging.
variable "access_log_format" {
  description = "The format of the access log file."
  type        = string
  default     = <<EOF
  {
	"requestTime": "$context.requestTime",
	"requestId": "$context.requestId",
	"httpMethod": "$context.httpMethod",
	"path": "$context.path",
	"resourcePath": "$context.resourcePath",
	"status": $context.status,
	"responseLatency": $context.responseLatency,
  "xrayTraceId": "$context.xrayTraceId",
  "integrationRequestId": "$context.integration.requestId",
	"functionResponseStatus": "$context.integration.status",
  "integrationLatency": "$context.integration.latency",
	"integrationServiceStatus": "$context.integration.integrationStatus",
  "authorizeResultStatus": "$context.authorize.status",
	"authorizerServiceStatus": "$context.authorizer.status",
	"authorizerLatency": "$context.authorizer.latency",
	"authorizerRequestId": "$context.authorizer.requestId",
  "ip": "$context.identity.sourceIp",
	"userAgent": "$context.identity.userAgent",
	"principalId": "$context.authorizer.principalId",
	"cognitoUser": "$context.identity.cognitoIdentityId",
  "user": "$context.identity.user"
}
  EOF
}

variable "account_settings_enabled" {
  type        = bool
  description = "Whether to configure the API Gateway account CloudWatch Logs role when logging is enabled."
  default     = true
}

variable "account_settings_iam_role_arn" {
  type        = string
  description = "Existing IAM role ARN for API Gateway CloudWatch logging. If null, the account-settings module creates one."
  default     = null
}

variable "custom_domain_name" {
  type        = string
  description = "Custom hostname for the API Gateway, for example api.example.com. Empty disables custom domain creation."
  default     = ""
}

variable "custom_domain_certificate_arn" {
  type        = string
  description = "ACM certificate ARN for the custom API Gateway hostname."
  default     = ""
}

variable "custom_domain_endpoint_type" {
  type        = string
  description = "The API Gateway custom domain endpoint type."
  default     = "REGIONAL"

  validation {
    condition     = contains(["EDGE", "REGIONAL"], var.custom_domain_endpoint_type)
    error_message = "Valid values for custom_domain_endpoint_type are EDGE or REGIONAL."
  }
}

variable "custom_domain_security_policy" {
  type        = string
  description = "TLS security policy for the API Gateway custom domain."
  default     = "TLS_1_2"

  validation {
    condition     = contains(["TLS_1_0", "TLS_1_2"], var.custom_domain_security_policy)
    error_message = "Valid values for custom_domain_security_policy are TLS_1_0 or TLS_1_2."
  }
}

variable "custom_domain_base_path" {
  type        = string
  description = "Base path mapping for the custom domain. Empty maps the domain root to the API stage."
  default     = ""
}

variable "route53_record_enabled" {
  type        = bool
  description = "Whether to create a Route53 alias record for the API Gateway custom domain."
  default     = false
}

variable "route53_zone_id" {
  type        = string
  description = "Route53 hosted zone ID for the custom domain record. If empty, route53_zone_name is used."
  default     = ""
}

variable "route53_zone_name" {
  type        = string
  description = "Route53 hosted zone name for the custom domain record lookup when route53_zone_id is not set."
  default     = ""
}

variable "route53_private_zone" {
  type        = bool
  description = "Whether the looked-up Route53 hosted zone is private."
  default     = false
}

variable "route53_record_allow_overwrite" {
  type        = bool
  description = "Allow Terraform to overwrite an existing Route53 custom domain record."
  default     = false
}

variable "route53_record_evaluate_target_health" {
  type        = bool
  description = "Whether Route53 evaluates target health for the custom domain alias record."
  default     = false
}

# Resource policy examples: https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-resource-policies.html
variable "rest_api_policy" {
  description = "The IAM policy document for the API."
  type        = string
  default     = null
}

variable "vpc_id" {
  type        = string
  description = "The VPC the VPC link v2 and its security group are created in. Required when vpc_link_subnet_ids is set."
  default     = ""
}

variable "vpc_link_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for the VPC link v2 network interfaces. Empty creates no VPC link."
  default     = []
}

variable "private_routes" {
  type        = map(list(string))
  description = <<-EOT
    Paths proxied to the private integration ALB through the VPC link, mapped to their allowed HTTP methods,
    e.g. { "/auth/api/oauth2/token" = ["GET", "POST"] }. A trailing {name+} proxies everything below the path.
    API Gateway answers 403 for any path or method not declared here or in openapi_config. Needs vpc_link_subnet_ids.
  EOT
  default     = {}
}

variable "private_integration_alb_tags" {
  type        = map(string)
  description = "Tags that match exactly one ALB to send private_routes to, e.g. the AWS Load Balancer Controller's elbv2.k8s.aws/cluster and ingress.k8s.aws/stack tags."
  default     = {}
}

variable "private_integration_host" {
  type        = string
  description = "Host name private_routes are sent to. API Gateway sends it as the Host header and, over HTTPS, checks it against the ALB's certificate."
  default     = ""
}

variable "private_integration_scheme" {
  type        = string
  description = "Scheme private_routes use to reach the ALB: https or http."
  default     = "https"

  validation {
    condition     = contains(["https", "http"], var.private_integration_scheme)
    error_message = "private_integration_scheme must be https or http."
  }
}

variable "private_integration_timeout_milliseconds" {
  type        = number
  description = "Integration timeout for private_routes, between 50 and 29000 ms."
  default     = 29000
}

variable "web_acl_arn" {
  type        = string
  description = "ARN of a regional WAFv2 web ACL to associate with the stage. Null associates none."
  default     = null
}

variable "iam_tags_enabled" {
  type        = string
  description = "Enable/disable tags on IAM roles and policies"
  default     = true
}

variable "permissions_boundary" {
  type        = string
  default     = ""
  description = "ARN of the policy that is used to set the permissions boundary for the IAM role"
}

variable "stage_name" {
  type        = string
  default     = ""
  description = "The name of the stage"
}

variable "throttling_burst_limit" {
  description = "The API request burst limit"
  type        = number
  default     = -1
}

variable "throttling_rate_limit" {
  description = "The API request rate limit"
  type        = number
  default     = -1
}
