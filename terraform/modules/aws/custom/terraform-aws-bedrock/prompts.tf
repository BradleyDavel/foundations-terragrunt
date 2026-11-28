# Prompt versions are computed on aws_bedrockagent_prompt; no separate version resource is needed.
# Applications reference managed prompts through the prompt_arns output.

resource "aws_bedrockagent_prompt" "this" {
  for_each    = local.enabled && var.create_prompts ? var.prompts : {}
  name        = "${module.this.id}-${each.key}"
  description = each.value.description

  variant {
    name          = "default"
    template_type = "TEXT"
    model_id      = each.value.model_id

    template_configuration {
      text {
        text = each.value.template

        dynamic "input_variable" {
          for_each = each.value.input_variables
          content {
            name = input_variable.value
          }
        }
      }
    }

    inference_configuration {
      text {
        max_tokens  = each.value.max_tokens
        temperature = each.value.temperature
        top_p       = each.value.top_p
      }
    }
  }

  tags = module.this.tags
}
