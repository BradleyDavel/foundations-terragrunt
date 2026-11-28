locals {
  create_managed_kb    = local.enabled && var.create_managed_knowledge_base
  managed_kb_name      = "${module.this.id}-managed-kb"
  managed_kb_kms_alias = coalesce(var.managed_knowledge_base_kms_alias, "alias/${local.managed_kb_name}")
  managed_kb_arn_glob  = "arn:aws:bedrock:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:knowledge-base/*"
}

resource "aws_kms_key" "managed_kb" {
  count = local.create_managed_kb ? 1 : 0

  description             = "Managed knowledge base source documents in ${var.managed_knowledge_base_source_bucket_name}"
  enable_key_rotation     = true
  deletion_window_in_days = 30

  tags = module.this.tags
}

resource "aws_kms_alias" "managed_kb" {
  count = local.create_managed_kb ? 1 : 0

  name          = local.managed_kb_kms_alias
  target_key_id = aws_kms_key.managed_kb[0].key_id
}

resource "aws_s3_bucket" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket = var.managed_knowledge_base_source_bucket_name
  tags   = module.this.tags

  lifecycle {
    precondition {
      condition     = var.managed_knowledge_base_source_bucket_name != null
      error_message = "create_managed_knowledge_base needs managed_knowledge_base_source_bucket_name."
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket = aws_s3_bucket.managed_kb_source[0].id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket                  = aws_s3_bucket.managed_kb_source[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket = aws_s3_bucket.managed_kb_source[0].id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket = aws_s3_bucket.managed_kb_source[0].id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.managed_kb[0].arn
    }
    bucket_key_enabled = true
  }
}

data "aws_iam_policy_document" "managed_kb_source_bucket" {
  count = local.create_managed_kb ? 1 : 0

  statement {
    sid     = "DenyInsecureTransport"
    effect  = "Deny"
    actions = ["s3:*"]
    resources = [
      aws_s3_bucket.managed_kb_source[0].arn,
      "${aws_s3_bucket.managed_kb_source[0].arn}/*",
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "managed_kb_source" {
  count = local.create_managed_kb ? 1 : 0

  bucket = aws_s3_bucket.managed_kb_source[0].id
  policy = data.aws_iam_policy_document.managed_kb_source_bucket[0].json

  depends_on = [aws_s3_bucket_public_access_block.managed_kb_source]
}

data "aws_iam_policy_document" "managed_kb_assume" {
  count = local.create_managed_kb ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current.account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [local.managed_kb_arn_glob]
    }
  }
}

resource "aws_iam_role" "managed_kb" {
  count = local.create_managed_kb ? 1 : 0

  name               = local.managed_kb_name
  assume_role_policy = data.aws_iam_policy_document.managed_kb_assume[0].json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "managed_kb" {
  count = local.create_managed_kb ? 1 : 0

  name = "managed-knowledge-base"
  role = aws_iam_role.managed_kb[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "S3ListBucket"
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = [aws_s3_bucket.managed_kb_source[0].arn]
        Condition = {
          StringEquals = { "aws:ResourceAccount" = data.aws_caller_identity.current.account_id }
        }
      },
      {
        Sid      = "S3GetObject"
        Effect   = "Allow"
        Action   = ["s3:GetObject"]
        Resource = ["${aws_s3_bucket.managed_kb_source[0].arn}/*"]
        Condition = {
          StringEquals = { "aws:ResourceAccount" = data.aws_caller_identity.current.account_id }
        }
      },
      {
        Sid      = "SourceDocumentKey"
        Effect   = "Allow"
        Action   = ["kms:Decrypt", "kms:DescribeKey"]
        Resource = [aws_kms_key.managed_kb[0].arn]
      },
    ]
  })
}

resource "aws_bedrockagent_knowledge_base" "managed" {
  count = local.create_managed_kb ? 1 : 0

  name        = local.managed_kb_name
  description = var.managed_knowledge_base_description
  role_arn    = aws_iam_role.managed_kb[0].arn

  knowledge_base_configuration {
    type = "MANAGED"

    managed_knowledge_base_configuration {
      embedding_model_type = "MANAGED"
    }
  }

  tags = module.this.tags

  depends_on = [aws_iam_role_policy.managed_kb]
}

resource "aws_bedrockagent_data_source" "managed_s3" {
  count = local.create_managed_kb ? 1 : 0

  knowledge_base_id    = aws_bedrockagent_knowledge_base.managed[0].id
  name                 = "${local.managed_kb_name}-s3"
  data_deletion_policy = "DELETE"

  data_source_configuration {
    type = "MANAGED_KNOWLEDGE_BASE_CONNECTOR"

    managed_knowledge_base_connector_configuration {
      connector_parameters = jsonencode({
        type    = "S3"
        version = "1"
        connectionConfiguration = {
          bucketName           = aws_s3_bucket.managed_kb_source[0].bucket
          bucketOwnerAccountId = data.aws_caller_identity.current.account_id
        }
      })
    }
  }
}
