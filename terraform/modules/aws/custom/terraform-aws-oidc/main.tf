locals {
  enabled = module.this.enabled
}

resource "aws_iam_openid_connect_provider" "this" {
  count = local.enabled ? 1 : 0

  url = var.url

  client_id_list = var.client_id_list

  # Optional in modern AWS flows; if null, Terraform omits it.
  # AWS IAM can retrieve the thumbprint automatically if you do not provide one.
  thumbprint_list = var.thumbprint_list

  tags = merge(
    module.this.tags,
    var.additional_resource_tags
  )
}