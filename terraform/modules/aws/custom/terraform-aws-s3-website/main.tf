locals {
  logs_bucket_id = var.logs_enabled ? aws_s3_bucket.logs[0].id : null

  create_route53 = var.parent_zone_id != "" || var.parent_zone_name != ""
}

resource "aws_s3_bucket" "default" {
  bucket        = module.this.id
  force_destroy = var.force_destroy
  tags          = module.this.tags
}

resource "aws_s3_bucket_website_configuration" "default" {
  bucket = aws_s3_bucket.default.id

  dynamic "index_document" {
    for_each = var.redirect_all_requests_to == "" ? [1] : []
    content {
      suffix = var.index_document
    }
  }

  dynamic "error_document" {
    for_each = var.redirect_all_requests_to == "" && var.error_document != "" ? [1] : []
    content {
      key = var.error_document
    }
  }

  dynamic "redirect_all_requests_to" {
    for_each = var.redirect_all_requests_to != "" ? [var.redirect_all_requests_to] : []
    content {
      host_name = redirect_all_requests_to.value
    }
  }
}

resource "aws_s3_bucket_versioning" "default" {
  bucket = aws_s3_bucket.default.id

  versioning_configuration {
    status = var.versioning_enabled ? "Enabled" : "Suspended"
  }
}

resource "aws_s3_bucket_cors_configuration" "default" {
  count  = length(var.cors_allowed_origins) > 0 ? 1 : 0
  bucket = aws_s3_bucket.default.id

  cors_rule {
    allowed_headers = var.cors_allowed_headers
    allowed_methods = var.cors_allowed_methods
    allowed_origins = var.cors_allowed_origins
    expose_headers  = var.cors_expose_headers
    max_age_seconds = var.cors_max_age_seconds
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "default" {
  count  = var.encryption_enabled ? 1 : 0
  bucket = aws_s3_bucket.default.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "default" {
  bucket = aws_s3_bucket.default.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

data "aws_iam_policy_document" "default" {
  dynamic "statement" {
    for_each = var.allow_ssl_requests_only ? [1] : []
    content {
      sid     = "DenyNonSSLRequests"
      effect  = "Deny"
      actions = ["s3:*"]
      principals {
        type        = "*"
        identifiers = ["*"]
      }
      resources = [
        aws_s3_bucket.default.arn,
        "${aws_s3_bucket.default.arn}/*",
      ]
      condition {
        test     = "Bool"
        variable = "aws:SecureTransport"
        values   = ["false"]
      }
    }
  }

  statement {
    sid     = "AllowPublicRead"
    effect  = "Allow"
    actions = ["s3:GetObject"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    resources = ["${aws_s3_bucket.default.arn}/*"]
  }

  dynamic "statement" {
    for_each = var.deployment_arns
    content {
      sid    = "AllowDeployment${index(keys(var.deployment_arns), statement.key)}"
      effect = "Allow"
      actions = length(statement.value) > 0 ? statement.value : var.deployment_actions
      principals {
        type        = "AWS"
        identifiers = [statement.key]
      }
      resources = [
        aws_s3_bucket.default.arn,
        "${aws_s3_bucket.default.arn}/*",
      ]
    }
  }

  dynamic "statement" {
    for_each = length(var.replication_source_principal_arns) > 0 ? [1] : []
    content {
      sid    = "AllowReplication"
      effect = "Allow"
      actions = [
        "s3:ReplicateObject",
        "s3:ReplicateDelete",
        "s3:ReplicateTags",
        "s3:GetObjectVersionTagging",
        "s3:ObjectOwnerOverrideToBucketOwner",
      ]
      principals {
        type        = "AWS"
        identifiers = var.replication_source_principal_arns
      }
      resources = ["${aws_s3_bucket.default.arn}/*"]
    }
  }
}

resource "aws_s3_bucket_policy" "default" {
  bucket = aws_s3_bucket.default.id
  policy = data.aws_iam_policy_document.default.json

  depends_on = [aws_s3_bucket_public_access_block.default]
}

resource "aws_s3_bucket" "logs" {
  count         = var.logs_enabled ? 1 : 0
  bucket        = "${module.this.id}-logs"
  force_destroy = var.force_destroy
  tags          = module.this.tags
}

resource "aws_s3_bucket_lifecycle_configuration" "logs" {
  count  = var.logs_enabled ? 1 : 0
  bucket = aws_s3_bucket.logs[0].id

  rule {
    id     = "log-lifecycle"
    status = "Enabled"

    transition {
      days          = var.logs_standard_transition_days
      storage_class = "STANDARD_IA"
    }

    transition {
      days          = var.logs_glacier_transition_days
      storage_class = "GLACIER"
    }

    expiration {
      days = var.logs_expiration_days
    }
  }
}

resource "aws_s3_bucket_logging" "default" {
  count  = var.logs_enabled ? 1 : 0
  bucket = aws_s3_bucket.default.id

  target_bucket = aws_s3_bucket.logs[0].id
  target_prefix = "log/"
}

data "aws_route53_zone" "default" {
  count   = local.create_route53 ? 1 : 0
  zone_id = var.parent_zone_id != "" ? var.parent_zone_id : null
  name    = var.parent_zone_id == "" && var.parent_zone_name != "" ? var.parent_zone_name : null
}

resource "aws_route53_record" "default" {
  count   = local.create_route53 ? 1 : 0
  zone_id = data.aws_route53_zone.default[0].zone_id
  name    = module.this.id
  type    = "CNAME"
  ttl     = 300
  records = [aws_s3_bucket_website_configuration.default.website_endpoint]
}
