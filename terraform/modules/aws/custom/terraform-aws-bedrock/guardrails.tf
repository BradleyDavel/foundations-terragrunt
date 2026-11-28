resource "aws_bedrock_guardrail" "this" {
  count = local.enabled && var.create_guardrail ? 1 : 0

  name        = module.this.id
  description = var.guardrail_description

  blocked_input_messaging   = var.guardrail_blocked_input_message
  blocked_outputs_messaging = var.guardrail_blocked_output_message

  dynamic "topic_policy_config" {
    for_each = length(var.guardrail_denied_topics) > 0 ? [1] : []
    content {
      dynamic "topics_config" {
        for_each = var.guardrail_denied_topics
        content {
          name       = topics_config.value.name
          definition = topics_config.value.definition
          examples   = topics_config.value.examples
          type       = "DENY"
        }
      }
    }
  }

  dynamic "sensitive_information_policy_config" {
    for_each = length(var.guardrail_pii_entities) > 0 || length(var.guardrail_regex_patterns) > 0 ? [1] : []
    content {
      dynamic "pii_entities_config" {
        for_each = var.guardrail_pii_entities
        content {
          type   = pii_entities_config.value.type
          action = pii_entities_config.value.action
        }
      }
      dynamic "regexes_config" {
        for_each = var.guardrail_regex_patterns
        content {
          name        = regexes_config.value.name
          description = regexes_config.value.description
          pattern     = regexes_config.value.pattern
          action      = regexes_config.value.action
        }
      }
    }
  }

  dynamic "content_policy_config" {
    for_each = length(var.guardrail_content_filters) > 0 ? [1] : []
    content {
      dynamic "filters_config" {
        for_each = var.guardrail_content_filters
        content {
          type            = filters_config.value.type
          input_strength  = filters_config.value.input_strength
          output_strength = filters_config.value.output_strength
        }
      }
    }
  }

  dynamic "word_policy_config" {
    for_each = length(var.guardrail_blocked_words) > 0 ? [1] : []
    content {
      dynamic "words_config" {
        for_each = var.guardrail_blocked_words
        content {
          text = words_config.value
        }
      }
    }
  }

  tags = module.this.tags
}

resource "aws_bedrock_guardrail_version" "this" {
  count         = local.enabled && var.create_guardrail ? 1 : 0
  guardrail_arn = aws_bedrock_guardrail.this[0].guardrail_arn
  description   = "Managed by Terraform"
}
