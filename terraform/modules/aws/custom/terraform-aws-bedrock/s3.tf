locals {
  kb_source_bucket_name   = coalesce(var.knowledge_base_source_bucket_name, "${module.this.id}-kb-source")
  data_automation_bucket_name = "${module.this.id}-data-automation"
}

# ── Knowledge Base source documents ───────────────────────────────────────────

resource "aws_s3_bucket" "knowledge_base_source" {
  count  = local.enabled && var.create_knowledge_base ? 1 : 0
  bucket = local.kb_source_bucket_name
  tags   = module.this.tags
}

resource "aws_s3_bucket_versioning" "knowledge_base_source" {
  count  = local.enabled && var.create_knowledge_base ? 1 : 0
  bucket = aws_s3_bucket.knowledge_base_source[0].id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "knowledge_base_source" {
  count  = local.enabled && var.create_knowledge_base ? 1 : 0
  bucket = aws_s3_bucket.knowledge_base_source[0].id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "knowledge_base_source" {
  count                   = local.enabled && var.create_knowledge_base ? 1 : 0
  bucket                  = aws_s3_bucket.knowledge_base_source[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ── Data Automation I/O (compliance document extraction input/output) ──────────

resource "aws_s3_bucket" "data_automation" {
  count  = local.enabled && var.create_data_automation_bucket ? 1 : 0
  bucket = local.data_automation_bucket_name
  tags   = module.this.tags
}

resource "aws_s3_bucket_versioning" "data_automation" {
  count  = local.enabled && var.create_data_automation_bucket ? 1 : 0
  bucket = aws_s3_bucket.data_automation[0].id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data_automation" {
  count  = local.enabled && var.create_data_automation_bucket ? 1 : 0
  bucket = aws_s3_bucket.data_automation[0].id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "data_automation" {
  count                   = local.enabled && var.create_data_automation_bucket ? 1 : 0
  bucket                  = aws_s3_bucket.data_automation[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
