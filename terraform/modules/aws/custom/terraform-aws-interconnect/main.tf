# AWS::Interconnect::Connection supplies managed multicloud connectivity through the existing AWS provider.
locals {
  accepting = nonsensitive(var.activation_key != null)
  template = merge({
    AWSTemplateFormatVersion = "2010-09-09"
    Resources = {
      Connection = {
        Type = "AWS::Interconnect::Connection"
        Properties = merge({
          AttachPoint = { for key, value in {
            DirectConnectGateway = var.attach_point.direct_connect_gateway
            Arn                  = var.attach_point.arn
          } : key => value if value != null }
          Description = var.description == null ? module.this.id : var.description
          Tags        = [for key, value in module.this.tags : { Key = key, Value = value }]
          }, {
          for key, value in {
            ActivationKey = local.accepting ? { Ref = "ActivationKey" } : null
            EnvironmentId = local.accepting ? null : var.environment_id
            Bandwidth     = local.accepting ? null : var.bandwidth
            RemoteAccount = local.accepting ? null : { Identifier = var.remote_account_id }
          } : key => value if value != null
        })
      }
    }
    Outputs = {
      Arn          = { Value = { Ref = "Connection" } }
      ConnectionId = { Value = { "Fn::GetAtt" = ["Connection", "ConnectionId"] } }
      SharedId     = { Value = { "Fn::GetAtt" = ["Connection", "SharedId"] } }
      State        = { Value = { "Fn::GetAtt" = ["Connection", "State"] } }
    }
    }, local.accepting ? {
    Parameters = { ActivationKey = { Type = "String", NoEcho = true } }
  } : {})
}

resource "aws_cloudformation_stack" "this" {
  count         = module.this.enabled ? 1 : 0
  name          = module.this.id
  template_body = jsonencode(local.template)
  parameters    = local.accepting ? { ActivationKey = var.activation_key } : {}
  tags          = module.this.tags

  lifecycle {
    precondition {
      condition = local.accepting ? (
        var.environment_id == null && var.bandwidth == null && var.remote_account_id == null
        ) : (
        var.environment_id != null && var.bandwidth != null && var.remote_account_id != null
      )
      error_message = "Supply either activation_key to accept a peer request, or environment_id, bandwidth and remote_account_id to initiate from AWS."
    }
    precondition {
      condition     = can(regex("^[A-Za-z][A-Za-z0-9-]{0,127}$", module.this.id))
      error_message = "The generated CloudFormation stack name must begin with a letter and contain at most 128 letters, digits or hyphens."
    }
  }
}
