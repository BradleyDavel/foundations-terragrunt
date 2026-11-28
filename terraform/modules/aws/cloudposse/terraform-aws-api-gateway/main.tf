locals {
  enabled                  = module.this.enabled
  create_rest_api_policy   = local.enabled && var.rest_api_policy != null
  create_log_group         = local.enabled && var.logging_level != "OFF"
  log_group_arn            = local.create_log_group ? module.cloudwatch_log_group.log_group_arn : null
  account_settings_enabled = local.create_log_group && var.account_settings_enabled
  vpc_link_enabled         = local.enabled && length(var.vpc_link_subnet_ids) > 0
  private_routes_enabled   = local.vpc_link_enabled && length(var.private_routes) > 0
  web_acl_enabled          = local.enabled && var.web_acl_arn != null
  custom_domain_enabled    = local.enabled && var.custom_domain_name != "" && var.custom_domain_certificate_arn != ""
  route53_record_enabled   = local.custom_domain_enabled && var.route53_record_enabled && (var.route53_zone_id != "" || var.route53_zone_name != "")
  route53_zone_id          = var.route53_zone_id != "" ? var.route53_zone_id : try(data.aws_route53_zone.custom_domain[0].zone_id, null)
  custom_domain_target_dns_name = try(
    var.custom_domain_endpoint_type == "EDGE" ? aws_api_gateway_domain_name.this[0].cloudfront_domain_name : aws_api_gateway_domain_name.this[0].regional_domain_name,
    null
  )
  custom_domain_target_zone_id = try(
    var.custom_domain_endpoint_type == "EDGE" ? aws_api_gateway_domain_name.this[0].cloudfront_zone_id : aws_api_gateway_domain_name.this[0].regional_zone_id,
    null
  )

  # One HTTP proxy operation per allowed method, sent to the ALB through the VPC link. Path
  # parameters, including a trailing {name+}, are passed through to the same place in the URI.
  private_route_paths = {
    for path, methods in(local.private_routes_enabled ? var.private_routes : {}) : path => {
      for method in methods : lower(method) => {
        parameters = [
          for param in regexall("\\{([^}+]+)\\+?\\}", path) : { name = param[0], in = "path", required = true, schema = { type = "string" } }
        ]
        responses = {
          default = { description = "Proxied to the private integration" }
        }
        "x-amazon-apigateway-integration" = {
          type                = "http_proxy"
          httpMethod          = upper(method)
          uri                 = "${var.private_integration_scheme}://${var.private_integration_host}${replace(path, "+}", "}")}"
          connectionType      = "VPC_LINK"
          connectionId        = "$${stageVariables.vpc_link_id}"
          integrationTarget   = data.aws_lb.private_integration[0].arn
          passthroughBehavior = "when_no_match"
          timeoutInMillis     = var.private_integration_timeout_milliseconds
          requestParameters = {
            for param in regexall("\\{([^}+]+)\\+?\\}", path) : "integration.request.path.${param[0]}" => "method.request.path.${param[0]}"
          }
        }
      }
    }
  }

  openapi_body = merge(var.openapi_config, {
    paths = merge(lookup(var.openapi_config, "paths", {}), local.private_route_paths)
  })
}

# The ALB the private routes are sent to, e.g. an ingress group's ALB found by its controller tags.
data "aws_lb" "private_integration" {
  count = local.private_routes_enabled ? 1 : 0

  tags = var.private_integration_alb_tags
}

resource "aws_api_gateway_rest_api" "this" {
  count = local.enabled ? 1 : 0

  name = module.this.id
  body = jsonencode(local.openapi_body)
  tags = module.this.tags

  endpoint_configuration {
    types            = [var.endpoint_type]
    vpc_endpoint_ids = var.vpc_endpoints
  }
}

resource "aws_api_gateway_rest_api_policy" "this" {
  count       = local.create_rest_api_policy ? 1 : 0
  rest_api_id = aws_api_gateway_rest_api.this[0].id

  policy = var.rest_api_policy
}

module "cloudwatch_log_group" {
  source  = "cloudposse/cloudwatch-logs/aws"
  version = "0.6.9"

  enabled              = local.create_log_group
  iam_tags_enabled     = var.iam_tags_enabled
  permissions_boundary = var.permissions_boundary

  retention_in_days = var.retention_in_days

  context = module.this.context
}

module "account_settings" {
  source = "./modules/account-settings"

  enabled              = local.account_settings_enabled
  name                 = "${module.this.name}-account-settings"
  iam_role_arn         = var.account_settings_iam_role_arn
  iam_tags_enabled     = var.iam_tags_enabled
  permissions_boundary = var.permissions_boundary

  context = module.this.context
}

resource "aws_api_gateway_deployment" "this" {
  count       = local.enabled ? 1 : 0
  rest_api_id = aws_api_gateway_rest_api.this[0].id

  triggers = {
    redeployment = sha1(jsonencode(aws_api_gateway_rest_api.this[0].body))
  }

  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_api_gateway_rest_api_policy.this]
}

resource "aws_api_gateway_stage" "this" {
  count                 = local.enabled ? 1 : 0
  deployment_id         = aws_api_gateway_deployment.this[0].id
  rest_api_id           = aws_api_gateway_rest_api.this[0].id
  stage_name            = var.stage_name != "" ? var.stage_name : module.this.stage
  xray_tracing_enabled  = var.xray_tracing_enabled
  cache_cluster_enabled = var.cache_enabled
  cache_cluster_size    = var.cache_cluster_size
  tags                  = module.this.tags

  variables = {
    vpc_link_id = local.vpc_link_enabled ? aws_apigatewayv2_vpc_link.this[0].id : null
  }

  dynamic "access_log_settings" {
    for_each = local.create_log_group ? [1] : []

    content {
      destination_arn = local.log_group_arn
      format          = replace(var.access_log_format, "\n", "")
    }
  }

  depends_on = [module.account_settings]
}

# Set the logging, metrics and tracing levels for all methods
resource "aws_api_gateway_method_settings" "all" {
  count       = local.enabled ? 1 : 0
  rest_api_id = aws_api_gateway_rest_api.this[0].id
  stage_name  = aws_api_gateway_stage.this[0].stage_name
  method_path = "*/*"

  settings {
    metrics_enabled                            = var.metrics_enabled
    logging_level                              = var.logging_level
    data_trace_enabled                         = var.data_trace_enabled
    caching_enabled                            = var.cache_enabled
    cache_ttl_in_seconds                       = var.cache_ttl_in_seconds
    cache_data_encrypted                       = var.cache_data_encrypted
    require_authorization_for_cache_control    = var.require_authorization_for_cache_control
    unauthorized_cache_control_header_strategy = var.unauthorized_cache_control_header_strategy
    throttling_rate_limit                      = var.throttling_rate_limit
    throttling_burst_limit                     = var.throttling_burst_limit
  }

  depends_on = [module.account_settings]
}

resource "aws_wafv2_web_acl_association" "this" {
  count = local.web_acl_enabled ? 1 : 0

  resource_arn = aws_api_gateway_stage.this[0].arn
  web_acl_arn  = var.web_acl_arn
}

# Optionally create a VPC link v2 so the REST API can reach load balancers in the VPC (e.g. an internal ALB)
data "aws_vpc" "vpc_link" {
  count = local.vpc_link_enabled ? 1 : 0

  id = var.vpc_id
}

resource "aws_security_group" "vpc_link" {
  count = local.vpc_link_enabled ? 1 : 0

  name        = "${module.this.id}-vpc-link"
  description = "VPC link for ${module.this.id} to reach load balancers in the VPC"
  vpc_id      = var.vpc_id
  tags        = module.this.tags
}

resource "aws_vpc_security_group_egress_rule" "vpc_link" {
  for_each = local.vpc_link_enabled ? toset(["80", "443"]) : toset([])

  security_group_id = aws_security_group.vpc_link[0].id
  description       = "Load balancers in the VPC on ${each.key}"
  ip_protocol       = "tcp"
  from_port         = tonumber(each.key)
  to_port           = tonumber(each.key)
  cidr_ipv4         = data.aws_vpc.vpc_link[0].cidr_block
  tags              = module.this.tags
}

resource "aws_apigatewayv2_vpc_link" "this" {
  count = local.vpc_link_enabled ? 1 : 0

  name               = module.this.id
  subnet_ids         = var.vpc_link_subnet_ids
  security_group_ids = [aws_security_group.vpc_link[0].id]
  tags               = module.this.tags
}

resource "aws_api_gateway_domain_name" "this" {
  count = local.custom_domain_enabled ? 1 : 0

  domain_name              = var.custom_domain_name
  certificate_arn          = var.custom_domain_endpoint_type == "EDGE" ? var.custom_domain_certificate_arn : null
  regional_certificate_arn = var.custom_domain_endpoint_type == "REGIONAL" ? var.custom_domain_certificate_arn : null
  security_policy          = var.custom_domain_security_policy
  tags                     = module.this.tags

  endpoint_configuration {
    types = [var.custom_domain_endpoint_type]
  }
}

resource "aws_api_gateway_base_path_mapping" "this" {
  count = local.custom_domain_enabled ? 1 : 0

  api_id      = aws_api_gateway_rest_api.this[0].id
  stage_name  = aws_api_gateway_stage.this[0].stage_name
  domain_name = aws_api_gateway_domain_name.this[0].domain_name
  base_path   = var.custom_domain_base_path == "" ? null : var.custom_domain_base_path
}

# The custom domain's zone and record live in the shared account, through the aws.shared provider.
data "aws_route53_zone" "custom_domain" {
  count    = local.custom_domain_enabled && var.route53_record_enabled && var.route53_zone_id == "" && var.route53_zone_name != "" ? 1 : 0
  provider = aws.shared

  name         = var.route53_zone_name
  private_zone = var.route53_private_zone
}

resource "aws_route53_record" "custom_domain" {
  count    = local.route53_record_enabled ? 1 : 0
  provider = aws.shared

  zone_id         = local.route53_zone_id
  name            = var.custom_domain_name
  type            = "A"
  allow_overwrite = var.route53_record_allow_overwrite

  alias {
    name                   = local.custom_domain_target_dns_name
    zone_id                = local.custom_domain_target_zone_id
    evaluate_target_health = var.route53_record_evaluate_target_health
  }
}
