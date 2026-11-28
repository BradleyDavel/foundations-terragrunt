resource "aws_bedrockagent_agent" "this" {
  count = local.enabled && var.create_agent ? 1 : 0

  agent_name                  = module.this.id
  agent_resource_role_arn     = aws_iam_role.agent[0].arn
  foundation_model            = var.agent_foundation_model
  instruction                 = var.agent_instruction
  description                 = var.agent_description
  idle_session_ttl_in_seconds = var.agent_session_ttl_seconds

  dynamic "guardrail_configuration" {
    for_each = var.create_guardrail ? [1] : []
    content {
      guardrail_identifier = aws_bedrock_guardrail.this[0].guardrail_id
      guardrail_version    = aws_bedrock_guardrail_version.this[0].version
    }
  }

  tags = module.this.tags
}

resource "aws_bedrockagent_agent_alias" "this" {
  count            = local.enabled && var.create_agent ? 1 : 0
  agent_id         = aws_bedrockagent_agent.this[0].agent_id
  agent_alias_name = var.agent_alias_name
  description      = "Managed by Terraform"
  tags             = module.this.tags
}

resource "aws_bedrockagent_agent_action_group" "this" {
  for_each = local.enabled && var.create_agent ? var.agent_action_groups : {}

  agent_id          = aws_bedrockagent_agent.this[0].agent_id
  agent_version     = "DRAFT"
  action_group_name = each.key
  description       = each.value.description

  action_group_executor {
    lambda = each.value.lambda_arn
  }

  api_schema {
    s3 {
      s3_bucket_name = each.value.schema_bucket
      s3_object_key  = each.value.schema_key
    }
  }

  skip_resource_in_use_check = true
}

resource "aws_bedrockagent_agent_knowledge_base_association" "this" {
  count = local.enabled && var.create_agent && var.create_knowledge_base ? 1 : 0

  agent_id             = aws_bedrockagent_agent.this[0].agent_id
  agent_version        = "DRAFT"
  description          = var.knowledge_base_description
  knowledge_base_id    = aws_bedrockagent_knowledge_base.this[0].id
  knowledge_base_state = "ENABLED"
}
