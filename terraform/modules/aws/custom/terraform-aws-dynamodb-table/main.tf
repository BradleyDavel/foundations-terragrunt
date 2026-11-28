locals {
  enabled = module.this.enabled
}

resource "aws_dynamodb_table" "this" {
  count = local.enabled ? 1 : 0

  name         = var.table_name
  billing_mode = var.billing_mode
  hash_key     = var.hash_key
  range_key    = var.range_key != "" ? var.range_key : null

  deletion_protection_enabled = var.deletion_protection_enabled

  dynamic "attribute" {
    for_each = var.key_attributes
    content {
      name = attribute.value.name
      type = attribute.value.type
    }
  }

  # Rows expire on their own so history never grows without bound.
  dynamic "ttl" {
    for_each = var.ttl_attribute_name != "" ? [1] : []
    content {
      attribute_name = var.ttl_attribute_name
      enabled        = true
    }
  }

  point_in_time_recovery {
    enabled = var.point_in_time_recovery_enabled
  }

  dynamic "server_side_encryption" {
    for_each = var.server_side_encryption_kms_key_arn != "" ? [1] : []
    content {
      enabled     = true
      kms_key_arn = var.server_side_encryption_kms_key_arn
    }
  }

  tags = module.this.tags
}
