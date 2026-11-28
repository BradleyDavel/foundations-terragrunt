locals {
  create_agentcore_gateway   = local.enabled && var.create_agentcore_gateway
  agentcore_arn_prefix       = "arn:aws:bedrock-agentcore:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}"
  agentcore_gateway_name     = coalesce(var.agentcore_gateway_name, module.this.id)
  agentcore_policy_engine    = replace(local.agentcore_gateway_name, "-", "_")
  agentcore_interceptor_arns = var.agentcore_gateway_request_interceptor_lambda_arn == null ? [] : [var.agentcore_gateway_request_interceptor_lambda_arn]
}

data "aws_iam_policy_document" "agentcore_gateway_assume" {
  count = local.create_agentcore_gateway ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["bedrock-agentcore.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current.account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = ["${local.agentcore_arn_prefix}:gateway/*"]
    }
  }
}

resource "aws_iam_role" "agentcore_gateway" {
  count = local.create_agentcore_gateway ? 1 : 0

  name               = "${local.agentcore_gateway_name}-gateway"
  assume_role_policy = data.aws_iam_policy_document.agentcore_gateway_assume[0].json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "agentcore_gateway" {
  count = local.create_agentcore_gateway ? 1 : 0

  name = "gateway-execution"
  role = aws_iam_role.agentcore_gateway[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat(
      [
        {
          Sid      = "PolicyEngineConfiguration"
          Effect   = "Allow"
          Action   = ["bedrock-agentcore:GetPolicyEngine"]
          Resource = [aws_bedrockagentcore_policy_engine.gateway[0].policy_engine_arn]
        },
        {
          Sid    = "PolicyEngineAuthorization"
          Effect = "Allow"
          Action = ["bedrock-agentcore:AuthorizeAction", "bedrock-agentcore:PartiallyAuthorizeActions"]
          Resource = [
            aws_bedrockagentcore_policy_engine.gateway[0].policy_engine_arn,
            "${local.agentcore_arn_prefix}:gateway/*",
          ]
        },
      ],
      length(local.agentcore_interceptor_arns) > 0 ? [
        {
          Sid      = "RequestInterceptor"
          Effect   = "Allow"
          Action   = ["lambda:InvokeFunction"]
          Resource = local.agentcore_interceptor_arns
        },
      ] : [],
    )
  })
}

resource "aws_bedrockagentcore_policy_engine" "gateway" {
  count = local.create_agentcore_gateway ? 1 : 0

  name        = local.agentcore_policy_engine
  description = "Cedar policies for the ${local.agentcore_gateway_name} gateway"
  tags        = module.this.tags
}

resource "aws_bedrockagentcore_gateway" "this" {
  count = local.create_agentcore_gateway ? 1 : 0

  name            = local.agentcore_gateway_name
  description     = var.agentcore_gateway_description
  role_arn        = aws_iam_role.agentcore_gateway[0].arn
  protocol_type   = "MCP"
  authorizer_type = "CUSTOM_JWT"

  authorizer_configuration {
    custom_jwt_authorizer {
      discovery_url    = try(var.agentcore_gateway_jwt_authorizer.discovery_url, "")
      allowed_audience = try(var.agentcore_gateway_jwt_authorizer.allowed_audience, [])
      allowed_clients  = try(var.agentcore_gateway_jwt_authorizer.allowed_clients, [])
    }
  }

  dynamic "interceptor_configuration" {
    for_each = local.agentcore_interceptor_arns

    content {
      interception_points = ["REQUEST"]

      interceptor {
        lambda {
          arn = interceptor_configuration.value
        }
      }

      input_configuration {
        pass_request_headers = true
      }
    }
  }

  policy_engine_configuration {
    arn  = aws_bedrockagentcore_policy_engine.gateway[0].policy_engine_arn
    mode = var.agentcore_gateway_policy_mode
  }

  tags = module.this.tags

  depends_on = [aws_iam_role_policy.agentcore_gateway]

  lifecycle {
    precondition {
      condition     = var.agentcore_gateway_jwt_authorizer != null
      error_message = "create_agentcore_gateway needs agentcore_gateway_jwt_authorizer: the inbound IdP's OIDC discovery URL and its allowed audiences or clients."
    }
  }
}

resource "aws_bedrockagentcore_gateway_target" "openapi" {
  for_each = local.create_agentcore_gateway ? var.agentcore_gateway_targets : {}

  name               = each.key
  description        = each.value.description
  gateway_identifier = aws_bedrockagentcore_gateway.this[0].gateway_id

  target_configuration {
    mcp {
      open_api_schema {
        inline_payload {
          payload = replace(each.value.openapi_schema, "{{base_url}}", coalesce(each.value.base_url, "unset"))
        }
      }
    }
  }

  dynamic "private_endpoint" {
    for_each = var.agentcore_gateway_target_vpc == null ? [] : [var.agentcore_gateway_target_vpc]

    content {
      managed_vpc_resource {
        vpc_identifier           = private_endpoint.value.vpc_id
        subnet_ids               = private_endpoint.value.subnet_ids
        security_group_ids       = private_endpoint.value.security_group_ids
        endpoint_ip_address_type = "IPV4"
      }
    }
  }

  lifecycle {
    precondition {
      condition     = each.value.base_url != null
      error_message = "Gateway target ${each.key} needs base_url: the HTTPS address, with a publicly trusted certificate, the gateway reaches the service at."
    }
  }
}

resource "aws_bedrockagentcore_policy" "gateway" {
  for_each = local.create_agentcore_gateway ? var.agentcore_gateway_cedar_policies : {}

  name             = each.key
  policy_engine_id = aws_bedrockagentcore_policy_engine.gateway[0].policy_engine_id

  definition {
    cedar {
      statement = replace(each.value, "{{gateway_arn}}", aws_bedrockagentcore_gateway.this[0].gateway_arn)
    }
  }

  depends_on = [aws_bedrockagentcore_gateway_target.openapi]
}
