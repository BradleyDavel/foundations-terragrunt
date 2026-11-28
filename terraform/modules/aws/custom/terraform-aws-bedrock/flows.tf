resource "aws_bedrockagent_flow" "this" {
  for_each           = local.enabled && var.create_flows ? var.flows : {}
  name               = "${module.this.id}-${each.key}"
  description        = each.value.description
  execution_role_arn = aws_iam_role.flow[0].arn

  definition {
    node {
      name = "FlowInputNode"
      type = "Input"

      output {
        name = "document"
        type = "String"
      }

      configuration {
        input {}
      }
    }

    node {
      name = "FlowOutputNode"
      type = "Output"

      input {
        name       = "document"
        type       = "String"
        expression = "$.data"
      }

      configuration {
        output {}
      }
    }

    connection {
      name   = "InputToOutput"
      source = "FlowInputNode"
      target = "FlowOutputNode"
      type   = "Data"

      configuration {
        data {
          source_output = "document"
          target_input  = "document"
        }
      }
    }
  }

  tags = module.this.tags
}
