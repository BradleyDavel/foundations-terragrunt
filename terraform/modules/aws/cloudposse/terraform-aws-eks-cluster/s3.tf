# Default cluster bucket - always created when create_cluster_bucket = true
resource "aws_s3_bucket" "cluster_bucket" {
  count  = local.enabled && var.create_cluster_bucket ? 1 : 0
  bucket = module.this.id

  force_destroy = var.s3_bucket_force_destroy

  tags = merge(module.this.tags, {
    Name    = module.this.id
    Cluster = module.this.id
    Type    = "cluster-default"
  })
}

resource "aws_s3_bucket_versioning" "cluster_bucket" {
  count  = local.enabled && var.create_cluster_bucket && var.s3_bucket_versioning ? 1 : 0
  bucket = aws_s3_bucket.cluster_bucket[0].id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cluster_bucket" {
  count  = local.enabled && var.create_cluster_bucket ? 1 : 0
  bucket = aws_s3_bucket.cluster_bucket[0].id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "cluster_bucket" {
  count  = local.enabled && var.create_cluster_bucket ? 1 : 0
  bucket = aws_s3_bucket.cluster_bucket[0].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Additional buckets - created based on additional_s3_buckets list
resource "aws_s3_bucket" "additional_buckets" {
  for_each = local.enabled ? toset(var.additional_s3_buckets) : toset([])
  bucket   = each.value

  force_destroy = var.s3_bucket_force_destroy

  tags = merge(module.this.tags, {
    Name    = each.value
    Cluster = module.this.id
    Type    = "additional"
  })
}

resource "aws_s3_bucket_versioning" "additional_buckets" {
  for_each = local.enabled && var.s3_bucket_versioning ? toset(var.additional_s3_buckets) : toset([])
  bucket   = aws_s3_bucket.additional_buckets[each.key].id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "additional_buckets" {
  for_each = local.enabled ? toset(var.additional_s3_buckets) : toset([])
  bucket   = aws_s3_bucket.additional_buckets[each.key].id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "additional_buckets" {
  for_each = local.enabled ? toset(var.additional_s3_buckets) : toset([])
  bucket   = aws_s3_bucket.additional_buckets[each.key].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# IAM policy for cluster workloads to access S3 buckets
resource "aws_iam_policy" "cluster_s3_access" {
  count = local.enabled && (var.create_cluster_bucket || length(var.additional_s3_buckets) > 0) ? 1 : 0
  name  = "${module.this.id}-s3-access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ListBuckets"
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]
        Resource = concat(
          var.create_cluster_bucket ? ["arn:aws:s3:::${module.this.id}"] : [],
          [for b in var.additional_s3_buckets : "arn:aws:s3:::${b}"]
        )
      },
      {
        Sid    = "ObjectAccess"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:GetObjectVersion",
          "s3:DeleteObjectVersion"
        ]
        Resource = concat(
          var.create_cluster_bucket ? ["arn:aws:s3:::${module.this.id}/*"] : [],
          [for b in var.additional_s3_buckets : "arn:aws:s3:::${b}/*"]
        )
      }
    ]
  })

  tags = module.this.tags
}

