data "aws_iam_policy_document" "bedrock_assume" {
  statement {
    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current.account_id]
    }
  }
}

# ── Knowledge Base service role ────────────────────────────────────────────────

resource "aws_iam_role" "knowledge_base" {
  count              = local.enabled && var.create_knowledge_base ? 1 : 0
  name               = "${module.this.id}-kb"
  assume_role_policy = data.aws_iam_policy_document.bedrock_assume.json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "knowledge_base_s3" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0
  name  = "s3-read"
  role  = aws_iam_role.knowledge_base[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3Read"
        Effect = "Allow"
        Action = ["s3:GetObject", "s3:ListBucket"]
        Resource = [
          aws_s3_bucket.knowledge_base_source[0].arn,
          "${aws_s3_bucket.knowledge_base_source[0].arn}/*",
        ]
      },
      {
        Sid    = "EmbeddingModel"
        Effect = "Allow"
        Action = ["bedrock:InvokeModel"]
        Resource = "arn:aws:bedrock:${data.aws_region.current.region}::foundation-model/${var.knowledge_base_embedding_model_id}"
      },
      {
        Sid      = "OpenSearchServerless"
        Effect   = "Allow"
        Action   = ["aoss:APIAccessAll"]
        Resource = aws_opensearchserverless_collection.this[0].arn
      },
    ]
  })
}

# ── Agent service role ─────────────────────────────────────────────────────────

resource "aws_iam_role" "agent" {
  count              = local.enabled && var.create_agent ? 1 : 0
  name               = "${module.this.id}-agent"
  assume_role_policy = data.aws_iam_policy_document.bedrock_assume.json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "agent_model" {
  count = local.enabled && var.create_agent ? 1 : 0
  name  = "model-invoke"
  role  = aws_iam_role.agent[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat(
      [
        {
          Sid    = "InvokeModels"
          Effect = "Allow"
          Action = ["bedrock:InvokeModel", "bedrock:InvokeModelWithResponseStream"]
          Resource = var.agent_allowed_model_arns
        },
      ],
      var.create_knowledge_base ? [
        {
          Sid    = "RetrieveKnowledgeBase"
          Effect = "Allow"
          Action = ["bedrock:Retrieve", "bedrock:RetrieveAndGenerate"]
          Resource = [aws_bedrockagent_knowledge_base.this[0].arn]
        },
      ] : [],
      var.create_guardrail ? [
        {
          Sid    = "ApplyGuardrail"
          Effect = "Allow"
          Action = ["bedrock:ApplyGuardrail"]
          Resource = [aws_bedrock_guardrail.this[0].guardrail_arn]
        },
      ] : [],
    )
  })
}

# ── Flow execution role ────────────────────────────────────────────────────────

resource "aws_iam_role" "flow" {
  count              = local.enabled && var.create_flows ? 1 : 0
  name               = "${module.this.id}-flow"
  assume_role_policy = data.aws_iam_policy_document.bedrock_assume.json
  tags               = module.this.tags
}

resource "aws_iam_role_policy" "flow_model" {
  count = local.enabled && var.create_flows ? 1 : 0
  name  = "model-invoke"
  role  = aws_iam_role.flow[0].id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "InvokeModels"
        Effect = "Allow"
        Action = ["bedrock:InvokeModel"]
        Resource = var.flow_allowed_model_arns
      },
    ]
  })
}
