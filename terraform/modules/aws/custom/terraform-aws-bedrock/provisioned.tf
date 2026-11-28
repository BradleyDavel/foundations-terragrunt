# Provisioned capacity incurs hourly cost from creation, regardless of usage.
# Enable for production capacity needs or custom-model requirements after assessing on-demand options.

resource "aws_bedrock_provisioned_model_throughput" "this" {
  for_each               = local.enabled ? var.provisioned_throughput : {}
  provisioned_model_name = "${module.this.id}-${each.key}"
  model_arn              = each.value.model_arn
  model_units            = each.value.model_units
  tags                   = module.this.tags
}
