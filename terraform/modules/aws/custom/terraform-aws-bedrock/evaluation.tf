locals {
  create_evaluation          = local.enabled && var.create_evaluation
  evaluation_job_arn_pattern = "arn:aws:bedrock:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:evaluation-job/*"
}

data "aws_iam_policy_document" "evaluation_key" {
  count = local.create_evaluation ? 1 : 0

  statement {
    sid       = "AccountAdministration"
    actions   = ["kms:*"]
    resources = ["*"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
  }

  statement {
    sid       = "BedrockEvaluationJobDataKeys"
    actions   = ["kms:GenerateDataKey", "kms:Decrypt"]
    resources = ["*"]

    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }

    condition {
      test     = "ArnLike"
      variable = "kms:EncryptionContext:evaluationJobArn"
      values   = [local.evaluation_job_arn_pattern]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [local.evaluation_job_arn_pattern]
    }
  }

  statement {
    sid       = "BedrockEvaluationJobDescribeKey"
    actions   = ["kms:DescribeKey"]
    resources = ["*"]

    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [local.evaluation_job_arn_pattern]
    }
  }
}

resource "aws_kms_key" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  description             = "Bedrock evaluation datasets and results"
  enable_key_rotation     = true
  deletion_window_in_days = 30
  policy                  = data.aws_iam_policy_document.evaluation_key[0].json

  tags = module.this.tags
}

resource "aws_kms_alias" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  name          = var.evaluation_kms_alias
  target_key_id = aws_kms_key.evaluation[0].key_id
}

resource "aws_s3_bucket" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket = var.evaluation_bucket_name
  tags   = module.this.tags

  lifecycle {
    precondition {
      condition     = var.evaluation_bucket_name != null && length(var.evaluation_model_arns) > 0
      error_message = "create_evaluation needs evaluation_bucket_name and at least one evaluation_model_arns entry."
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket = aws_s3_bucket.evaluation[0].id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket                  = aws_s3_bucket.evaluation[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket = aws_s3_bucket.evaluation[0].id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.evaluation[0].arn
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket = aws_s3_bucket.evaluation[0].id

  rule {
    id     = "expire-after-${var.evaluation_object_expiration_days}-days"
    status = "Enabled"

    filter {}

    expiration {
      days = var.evaluation_object_expiration_days
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = 1
    }
  }
}

data "aws_iam_policy_document" "evaluation_bucket" {
  count = local.create_evaluation ? 1 : 0

  statement {
    sid     = "DenyInsecureTransport"
    effect  = "Deny"
    actions = ["s3:*"]
    resources = [
      aws_s3_bucket.evaluation[0].arn,
      "${aws_s3_bucket.evaluation[0].arn}/*",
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

resource "aws_s3_bucket_policy" "evaluation" {
  count = local.create_evaluation ? 1 : 0

  bucket = aws_s3_bucket.evaluation[0].id
  policy = data.aws_iam_policy_document.evaluation_bucket[0].json

  depends_on = [aws_s3_bucket_public_access_block.evaluation]
}

data "aws_iam_policy_document" "evaluation_job_assume" {
  count = local.create_evaluation ? 1 : 0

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
      values   = [local.evaluation_job_arn_pattern]
    }
  }
}

resource "aws_iam_role" "evaluation_job" {
  count = local.create_evaluation ? 1 : 0

  name               = var.evaluation_job_role_name
  assume_role_policy = data.aws_iam_policy_document.evaluation_job_assume[0].json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "evaluation_job" {
  count = local.create_evaluation ? 1 : 0

  name = "evaluation-job"
  role = aws_iam_role.evaluation_job[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EvaluationBucket"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject",
          "s3:GetBucketLocation",
          "s3:AbortMultipartUpload",
          "s3:ListBucketMultipartUploads",
        ]
        Resource = [
          aws_s3_bucket.evaluation[0].arn,
          "${aws_s3_bucket.evaluation[0].arn}/*",
        ]
      },
      {
        Sid      = "EvaluationKey"
        Effect   = "Allow"
        Action   = ["kms:Decrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
        Resource = aws_kms_key.evaluation[0].arn
      },
      {
        Sid      = "JudgeAndGeneratorModels"
        Effect   = "Allow"
        Action   = ["bedrock:InvokeModel", "bedrock:CreateModelInvocationJob", "bedrock:StopModelInvocationJob"]
        Resource = var.evaluation_model_arns
      },
    ]
  })
}
