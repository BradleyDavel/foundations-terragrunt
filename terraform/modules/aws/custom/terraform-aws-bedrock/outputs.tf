output "enabled_model_arns" {
  description = "List of enabled model ARNs"
  value = [
    for model_id in var.enabled_models :
    "arn:aws:bedrock:${data.aws_region.current.region}::foundation-model/${model_id}"
  ]
}

output "inference_profile_arns" {
  description = "Map of model ID to inference profile ARN (single-region models only)"
  value = {
    for model_id, profile in aws_bedrock_inference_profile.models :
    model_id => profile.arn
  }
}

output "inference_profile_ids" {
  description = "Map of model ID to inference profile ID (single-region models only)"
  value = {
    for model_id, profile in aws_bedrock_inference_profile.models :
    model_id => profile.id
  }
}

output "application_inference_profile_arns" {
  description = "Map of application inference profile key to ARN (the model_id a worker passes to use it)"
  value       = { for key, profile in aws_bedrock_inference_profile.application : key => profile.arn }
}

output "application_inference_profile_names" {
  description = "Map of application inference profile key to profile name"
  value       = { for key, profile in aws_bedrock_inference_profile.application : key => profile.name }
}

output "region" {
  description = "AWS region where Bedrock is configured"
  value       = data.aws_region.current.region
}

output "cross_region_model_arns" {
  description = "Map of model_id to system-defined cross-region inference profile ARN for models in cross_region_model_sources"
  value = {
    for model_id, cross_region_id in var.cross_region_model_sources :
    model_id => "arn:aws:bedrock:${data.aws_region.current.region}::inference-profile/${cross_region_id}"
  }
}

# ── Guardrail ──────────────────────────────────────────────────────────────────

output "guardrail_id" {
  description = "Bedrock Guardrail ID"
  value       = try(aws_bedrock_guardrail.this[0].guardrail_id, null)
}

output "guardrail_arn" {
  description = "Bedrock Guardrail ARN"
  value       = try(aws_bedrock_guardrail.this[0].guardrail_arn, null)
}

output "guardrail_version" {
  description = "Published Bedrock Guardrail version number"
  value       = try(aws_bedrock_guardrail_version.this[0].version, null)
}

# ── S3 ─────────────────────────────────────────────────────────────────────────

output "knowledge_base_source_bucket" {
  description = "Name of the S3 bucket that holds Knowledge Base source documents"
  value       = try(aws_s3_bucket.knowledge_base_source[0].bucket, null)
}

output "knowledge_base_source_bucket_arn" {
  description = "ARN of the Knowledge Base source S3 bucket"
  value       = try(aws_s3_bucket.knowledge_base_source[0].arn, null)
}

output "data_automation_bucket" {
  description = "Name of the S3 bucket used for Bedrock Data Automation I/O"
  value       = try(aws_s3_bucket.data_automation[0].bucket, null)
}

output "data_automation_bucket_arn" {
  description = "ARN of the Data Automation S3 bucket"
  value       = try(aws_s3_bucket.data_automation[0].arn, null)
}

# ── Knowledge Base ─────────────────────────────────────────────────────────────

output "knowledge_base_id" {
  description = "Bedrock Knowledge Base ID"
  value       = try(aws_bedrockagent_knowledge_base.this[0].id, null)
}

output "knowledge_base_arn" {
  description = "Bedrock Knowledge Base ARN"
  value       = try(aws_bedrockagent_knowledge_base.this[0].arn, null)
}

output "knowledge_base_data_source_id" {
  description = "Bedrock Knowledge Base S3 data source ID (used to trigger ingestion jobs)"
  value       = try(aws_bedrockagent_data_source.s3[0].data_source_id, null)
}

output "opensearch_collection_arn" {
  description = "OpenSearch Serverless collection ARN backing the Knowledge Base"
  value       = try(aws_opensearchserverless_collection.this[0].arn, null)
}

output "opensearch_collection_endpoint" {
  description = "OpenSearch Serverless collection endpoint URL"
  value       = try(aws_opensearchserverless_collection.this[0].collection_endpoint, null)
}

# ── Managed Knowledge Base ─────────────────────────────────────────────────────

output "managed_knowledge_base_id" {
  description = "Managed knowledge base ID (Retrieve with managedSearchConfiguration)"
  value       = try(aws_bedrockagent_knowledge_base.managed[0].id, null)
}

output "managed_knowledge_base_data_source_id" {
  description = "Managed knowledge base S3 data source ID (StartIngestionJob)"
  value       = try(aws_bedrockagent_data_source.managed_s3[0].data_source_id, null)
}

output "managed_knowledge_base_source_bucket" {
  description = "Bucket the managed knowledge base ingests"
  value       = try(aws_s3_bucket.managed_kb_source[0].bucket, null)
}

# ── AgentCore Gateway ──────────────────────────────────────────────────────────

output "agentcore_gateway_id" {
  description = "AgentCore Gateway ID"
  value       = try(aws_bedrockagentcore_gateway.this[0].gateway_id, null)
}

output "agentcore_gateway_arn" {
  description = "AgentCore Gateway ARN"
  value       = try(aws_bedrockagentcore_gateway.this[0].gateway_arn, null)
}

output "agentcore_gateway_url" {
  description = "AgentCore Gateway MCP endpoint"
  value       = try(aws_bedrockagentcore_gateway.this[0].gateway_url, null)
}

output "agentcore_policy_engine_arn" {
  description = "Policy engine attached to the gateway"
  value       = try(aws_bedrockagentcore_policy_engine.gateway[0].policy_engine_arn, null)
}

# ── IAM roles ─────────────────────────────────────────────────────────────────

output "knowledge_base_role_arn" {
  description = "IAM role ARN assumed by the Bedrock Knowledge Base service"
  value       = try(aws_iam_role.knowledge_base[0].arn, null)
}

output "agent_role_arn" {
  description = "IAM role ARN assumed by the Bedrock Agent service"
  value       = try(aws_iam_role.agent[0].arn, null)
}

output "flow_role_arn" {
  description = "IAM role ARN assumed by Bedrock Flow execution"
  value       = try(aws_iam_role.flow[0].arn, null)
}

# ── Prompts ────────────────────────────────────────────────────────────────────

output "prompt_arns" {
  description = "Map of prompt name → prompt ARN"
  value       = { for k, v in aws_bedrockagent_prompt.this : k => v.arn }
}

# ── Agent ──────────────────────────────────────────────────────────────────────

output "agent_id" {
  description = "Bedrock Agent ID"
  value       = try(aws_bedrockagent_agent.this[0].agent_id, null)
}

output "agent_arn" {
  description = "Bedrock Agent ARN"
  value       = try(aws_bedrockagent_agent.this[0].agent_arn, null)
}

output "agent_alias_id" {
  description = "Bedrock Agent alias ID (use this in InvokeAgent calls)"
  value       = try(aws_bedrockagent_agent_alias.this[0].agent_alias_id, null)
}

output "agent_alias_arn" {
  description = "Bedrock Agent alias ARN"
  value       = try(aws_bedrockagent_agent_alias.this[0].agent_alias_arn, null)
}

# ── Flows ──────────────────────────────────────────────────────────────────────

output "flow_ids" {
  description = "Map of flow name → flow ID"
  value       = { for k, v in aws_bedrockagent_flow.this : k => v.id }
}

output "flow_arns" {
  description = "Map of flow name → flow ARN"
  value       = { for k, v in aws_bedrockagent_flow.this : k => v.arn }
}

# ── Provisioned Throughput ─────────────────────────────────────────────────────

output "provisioned_model_arns" {
  description = "Map of provisioned throughput name → provisioned model ARN"
  value       = { for k, v in aws_bedrock_provisioned_model_throughput.this : k => v.provisioned_model_arn }
}

# ── Evaluation jobs ────────────────────────────────────────────────────────────

output "evaluation_bucket_name" {
  description = "Evaluation dataset and results bucket"
  value       = try(aws_s3_bucket.evaluation[0].bucket, null)
}

output "evaluation_kms_key_arn" {
  description = "KMS key for the evaluation bucket, passed to CreateEvaluationJob as customerEncryptionKeyId"
  value       = try(aws_kms_key.evaluation[0].arn, null)
}

output "evaluation_job_role_arn" {
  description = "Service role passed to CreateEvaluationJob as roleArn"
  value       = try(aws_iam_role.evaluation_job[0].arn, null)
}
