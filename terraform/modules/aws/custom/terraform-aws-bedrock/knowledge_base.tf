locals {
  kb_collection_name = "${module.this.id}-kb"
}

# ── OpenSearch Serverless (vector store for Knowledge Base) ────────────────────

resource "aws_opensearchserverless_security_policy" "kb_encryption" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0
  name  = "${module.this.id}-kb-enc"
  type  = "encryption"
  policy = jsonencode({
    Rules = [
      {
        ResourceType = "collection"
        Resource     = ["collection/${local.kb_collection_name}"]
      }
    ]
    AWSOwnedKey = true
  })
}

resource "aws_opensearchserverless_security_policy" "kb_network" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0
  name  = "${module.this.id}-kb-net"
  type  = "network"
  policy = jsonencode(concat(
    [
      merge(
        {
          Rules = [
            {
              ResourceType = "collection"
              Resource     = ["collection/${local.kb_collection_name}"]
            },
          ]
          AllowFromPublic = false
          SourceServices  = ["bedrock.amazonaws.com"]
        },
        length(var.knowledge_base_vpc_endpoints) > 0 ? { SourceVPCEs = var.knowledge_base_vpc_endpoints } : {}
      ),
    ],
    length(var.knowledge_base_vpc_endpoints) > 0 ? [
      {
        Rules = [
          {
            ResourceType = "dashboard"
            Resource     = ["collection/${local.kb_collection_name}"]
          },
        ]
        AllowFromPublic = false
        SourceVPCEs     = var.knowledge_base_vpc_endpoints
      },
    ] : [],
  ))
}

resource "aws_opensearchserverless_access_policy" "kb" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0
  name  = "${module.this.id}-kb-access"
  type  = "data"
  policy = jsonencode([
    {
      Rules = [
        {
          ResourceType = "index"
          Resource     = ["index/${local.kb_collection_name}/*"]
          Permission = [
            "aoss:CreateIndex",
            "aoss:DeleteIndex",
            "aoss:UpdateIndex",
            "aoss:DescribeIndex",
            "aoss:ReadDocument",
            "aoss:WriteDocument",
          ]
        },
        {
          ResourceType = "collection"
          Resource     = ["collection/${local.kb_collection_name}"]
          Permission = [
            "aoss:CreateCollectionItems",
            "aoss:DeleteCollectionItems",
            "aoss:UpdateCollectionItems",
            "aoss:DescribeCollectionItems",
          ]
        },
      ]
      Principal = [aws_iam_role.knowledge_base[0].arn]
    }
  ])
}

resource "aws_opensearchserverless_collection" "this" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0
  name  = local.kb_collection_name
  type  = "VECTORSEARCH"
  tags  = module.this.tags

  depends_on = [
    aws_opensearchserverless_security_policy.kb_encryption,
    aws_opensearchserverless_security_policy.kb_network,
    aws_opensearchserverless_access_policy.kb,
  ]
}

# ── OpenSearch vector index ────────────────────────────────────────────────────
# Must exist inside the collection before the Bedrock KB resource can reference it.

resource "null_resource" "kb_vector_index" {
  count = local.enabled && var.create_knowledge_base ? 1 : 0

  triggers = {
    collection_id = aws_opensearchserverless_collection.this[0].id
    index_name    = var.knowledge_base_vector_index_name
    vector_field  = var.knowledge_base_vector_field
    dimensions    = var.knowledge_base_embedding_dimensions
  }

  provisioner "local-exec" {
    command = "python3 ${path.module}/_scripts/create_kb_index.py"
    environment = {
      REGION         = data.aws_region.current.region
      ENDPOINT       = aws_opensearchserverless_collection.this[0].collection_endpoint
      INDEX_NAME     = var.knowledge_base_vector_index_name
      VECTOR_FIELD   = var.knowledge_base_vector_field
      TEXT_FIELD     = var.knowledge_base_text_field
      METADATA_FIELD = var.knowledge_base_metadata_field
      DIMENSIONS     = tostring(var.knowledge_base_embedding_dimensions)
    }
  }

  depends_on = [aws_opensearchserverless_collection.this]
}

# ── Bedrock Knowledge Base ─────────────────────────────────────────────────────

resource "aws_bedrockagent_knowledge_base" "this" {
  count       = local.enabled && var.create_knowledge_base ? 1 : 0
  name        = module.this.id
  role_arn    = aws_iam_role.knowledge_base[0].arn
  description = var.knowledge_base_description

  knowledge_base_configuration {
    type = "VECTOR"
    vector_knowledge_base_configuration {
      embedding_model_arn = "arn:aws:bedrock:${data.aws_region.current.region}::foundation-model/${var.knowledge_base_embedding_model_id}"
    }
  }

  storage_configuration {
    type = "OPENSEARCH_SERVERLESS"
    opensearch_serverless_configuration {
      collection_arn    = aws_opensearchserverless_collection.this[0].arn
      vector_index_name = var.knowledge_base_vector_index_name
      field_mapping {
        vector_field   = var.knowledge_base_vector_field
        text_field     = var.knowledge_base_text_field
        metadata_field = var.knowledge_base_metadata_field
      }
    }
  }

  tags = module.this.tags

  depends_on = [aws_opensearchserverless_collection.this, null_resource.kb_vector_index]
}

# ── S3 data source ─────────────────────────────────────────────────────────────

resource "aws_bedrockagent_data_source" "s3" {
  count             = local.enabled && var.create_knowledge_base ? 1 : 0
  knowledge_base_id = aws_bedrockagent_knowledge_base.this[0].id
  name              = "${module.this.id}-s3"

  data_source_configuration {
    type = "S3"
    s3_configuration {
      bucket_arn         = aws_s3_bucket.knowledge_base_source[0].arn
      inclusion_prefixes = length(var.knowledge_base_s3_inclusion_prefixes) > 0 ? var.knowledge_base_s3_inclusion_prefixes : null
    }
  }

  vector_ingestion_configuration {
    chunking_configuration {
      chunking_strategy = var.knowledge_base_chunking_strategy

      dynamic "fixed_size_chunking_configuration" {
        for_each = var.knowledge_base_chunking_strategy == "FIXED_SIZE" ? [1] : []
        content {
          max_tokens         = var.knowledge_base_chunk_max_tokens
          overlap_percentage = var.knowledge_base_chunk_overlap_percentage
        }
      }
    }
  }
}
