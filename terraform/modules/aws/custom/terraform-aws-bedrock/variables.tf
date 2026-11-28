variable "enabled_models" {
  type        = list(string)
  description = "List of Bedrock foundation model IDs to enable (e.g., amazon.nova-pro-v1:0)"
  default     = []
}

variable "create_inference_profiles" {
  type        = bool
  description = "Whether to create inference profiles for cost tracking"
  default     = true
}

variable "cross_region_model_sources" {
  type        = map(string)
  description = "Optional map of model_id → cross-region system model ID. When set, the inference profile copies from the cross-region system ARN (e.g. eu.amazon.nova-pro-v1:0) instead of the single-region foundation model ARN, enabling AWS cross-region routing for higher throughput and availability."
  default     = {}
}

# ── Application inference profiles (per capability) ───────────────────────────

variable "application_inference_profiles" {
  type = map(object({
    capability  = string
    environment = string
    worker      = string
    source_arn  = optional(string)
    cost_centre = optional(string, "machine-learning")
    description = optional(string)
  }))
  description = "Application inference profiles keyed by a short name. Each copies from source_arn (a foundation model ARN, or a system cross-region inference profile ARN) or, when source_arn is unset, from application_inference_profile_source_arn, and is tagged capability, environment, worker and cost-centre."
  default     = {}
}

variable "application_inference_profile_source_arn" {
  type        = string
  description = "Source ARN for every application_inference_profiles entry that sets no source_arn of its own. Changing it replaces those profiles, so their ARNs change."
  default     = null
}

# ── Guardrail ──────────────────────────────────────────────────────────────────

variable "create_guardrail" {
  type        = bool
  description = "Whether to create a Bedrock Guardrail with associated policies"
  default     = false
}

variable "guardrail_description" {
  type        = string
  description = "Description of the guardrail's purpose"
  default     = ""
}

variable "guardrail_blocked_input_message" {
  type        = string
  description = "Message returned to the user when an input is blocked by the guardrail"
  default     = "Request blocked by content policy."
}

variable "guardrail_blocked_output_message" {
  type        = string
  description = "Message returned to the user when a model output is blocked by the guardrail"
  default     = "Response blocked by content policy."
}

variable "guardrail_denied_topics" {
  type = list(object({
    name       = string
    definition = string
    examples   = optional(list(string), [])
  }))
  description = "Topics the guardrail should deny. Each entry requires a name, a plain-English definition, and optional example phrases."
  default     = []
}

variable "guardrail_pii_entities" {
  type = list(object({
    type   = string
    action = string
  }))
  description = "PII entity types to detect and act on. type: AWS PII type (e.g. EMAIL, UK_NATIONAL_INSURANCE_NUMBER). action: BLOCK or ANONYMIZE."
  default     = []
}

variable "guardrail_regex_patterns" {
  type = list(object({
    name        = string
    description = string
    pattern     = string
    action      = string
  }))
  description = "Custom regex patterns to match and act on. action: BLOCK or ANONYMIZE."
  default     = []
}

variable "guardrail_content_filters" {
  type = list(object({
    type            = string
    input_strength  = string
    output_strength = string
  }))
  description = "Content category filters. type: HATE, INSULTS, SEXUAL, VIOLENCE, MISCONDUCT, PROMPT_ATTACK. strength: NONE, LOW, MEDIUM, HIGH."
  default     = []
}

variable "guardrail_blocked_words" {
  type        = list(string)
  description = "Exact words or phrases to block in inputs and outputs"
  default     = []
}

# ── S3 ─────────────────────────────────────────────────────────────────────────

variable "knowledge_base_source_bucket_name" {
  type        = string
  description = "Override the KB source bucket name. Defaults to <module-id>-kb-source."
  default     = null
}

variable "create_data_automation_bucket" {
  type        = bool
  description = "Whether to create an S3 bucket for Bedrock Data Automation I/O (compliance document extraction)"
  default     = false
}

# ── Knowledge Base ─────────────────────────────────────────────────────────────

variable "create_knowledge_base" {
  type        = bool
  description = "Whether to create a Bedrock Knowledge Base backed by an OpenSearch Serverless vector store"
  default     = false
}

variable "knowledge_base_description" {
  type        = string
  description = "Description of the knowledge base contents"
  default     = ""
}

variable "knowledge_base_embedding_model_id" {
  type        = string
  description = "Foundation model ID to use for embedding documents into the vector store"
  default     = "amazon.titan-embed-text-v2:0"
}

variable "knowledge_base_vpc_endpoints" {
  type        = list(string)
  description = "OpenSearch Serverless VPC endpoint IDs allowed to reach the collection (and its dashboards). The collection is never public: Bedrock reaches it as a source service, and anything else, including the index-creation step, must come through one of these endpoints."
  default     = []
}

variable "knowledge_base_vector_index_name" {
  type        = string
  description = "Name of the OpenSearch vector index"
  default     = "bedrock-knowledge-base-default-index"
}

variable "knowledge_base_vector_field" {
  type        = string
  description = "Name of the vector field in the OpenSearch index"
  default     = "bedrock-knowledge-base-default-vector"
}

variable "knowledge_base_text_field" {
  type        = string
  description = "Name of the text chunk field in the OpenSearch index"
  default     = "AMAZON_BEDROCK_TEXT_CHUNK"
}

variable "knowledge_base_metadata_field" {
  type        = string
  description = "Name of the metadata field in the OpenSearch index"
  default     = "AMAZON_BEDROCK_METADATA"
}

variable "knowledge_base_s3_inclusion_prefixes" {
  type        = list(string)
  description = "S3 key prefixes to include in the data source. When empty, the entire bucket is ingested."
  default     = []
}

variable "knowledge_base_chunking_strategy" {
  type        = string
  description = "Document chunking strategy: FIXED_SIZE, NONE, HIERARCHICAL, or SEMANTIC"
  default     = "FIXED_SIZE"
  validation {
    condition     = contains(["FIXED_SIZE", "NONE", "HIERARCHICAL", "SEMANTIC"], var.knowledge_base_chunking_strategy)
    error_message = "knowledge_base_chunking_strategy must be one of: FIXED_SIZE, NONE, HIERARCHICAL, SEMANTIC."
  }
}

variable "knowledge_base_chunk_max_tokens" {
  type        = number
  description = "Maximum tokens per chunk when using FIXED_SIZE chunking"
  default     = 512
}

variable "knowledge_base_chunk_overlap_percentage" {
  type        = number
  description = "Percentage of token overlap between consecutive chunks when using FIXED_SIZE chunking"
  default     = 20
}

variable "knowledge_base_embedding_dimensions" {
  type        = number
  description = "Dimension of the embedding vectors. Must match the model output (Titan Embed Text v2 default: 1024; also supports 256 and 512)."
  default     = 1024
}

# ── Managed Knowledge Base ─────────────────────────────────────────────────────

variable "create_managed_knowledge_base" {
  type        = bool
  description = "Whether to create a MANAGED Bedrock knowledge base (service-managed vector store and embedding) with an S3 source bucket, its KMS key and service role"
  default     = false
}

variable "managed_knowledge_base_description" {
  type        = string
  description = "Description of the managed knowledge base"
  default     = ""
}

variable "managed_knowledge_base_source_bucket_name" {
  type        = string
  description = "Name of the S3 bucket the managed knowledge base ingests. Required when create_managed_knowledge_base is true."
  default     = null
}

variable "managed_knowledge_base_kms_alias" {
  type        = string
  description = "Alias of the KMS key that encrypts the source bucket. Defaults to alias/<module id>-managed-kb."
  default     = null
}

# ── AgentCore Gateway ──────────────────────────────────────────────────────────

variable "create_agentcore_gateway" {
  type        = bool
  description = "Whether to create an AgentCore Gateway (MCP, inbound JWT authorizer) with OpenAPI targets, a policy engine in front of it and its Cedar policies"
  default     = false
}

variable "agentcore_gateway_name" {
  type        = string
  description = "Gateway name. Defaults to the module id. The policy engine takes the same name with underscores."
  default     = null
}

variable "agentcore_gateway_description" {
  type        = string
  description = "Gateway description"
  default     = ""
}

variable "agentcore_gateway_jwt_authorizer" {
  type = object({
    discovery_url    = string
    allowed_audience = optional(list(string), [])
    allowed_clients  = optional(list(string), [])
  })
  description = "Inbound JWT authorizer: the OIDC discovery URL of the IdP that mints the caller's token, and the audiences or client ids to accept. Required when create_agentcore_gateway is true."
  default     = null
}

variable "agentcore_gateway_request_interceptor_lambda_arn" {
  type        = string
  description = "Lambda the gateway calls on every REQUEST, with the inbound request headers, to put the caller's bearer on the outbound call. Unset means no interceptor."
  default     = null
}

variable "agentcore_gateway_targets" {
  type = map(object({
    description    = optional(string, "")
    openapi_schema = string
    base_url       = optional(string)
  }))
  description = "OpenAPI targets keyed by target name (the prefix of every tool name, <target>___<operationId>). openapi_schema is an OpenAPI 3 document in which {{base_url}} is replaced by base_url, the HTTPS address the gateway reaches the service at."
  default     = {}
}

variable "agentcore_gateway_target_vpc" {
  type = object({
    vpc_id             = string
    subnet_ids         = list(string)
    security_group_ids = optional(list(string), [])
  })
  description = "Managed VPC egress for every target. Unset means the targets are reached over the internet."
  default     = null
}

variable "agentcore_gateway_policy_mode" {
  type        = string
  description = "How the gateway applies its policy engine: LOG_ONLY records decisions, ENFORCE denies"
  default     = "LOG_ONLY"

  validation {
    condition     = contains(["LOG_ONLY", "ENFORCE"], var.agentcore_gateway_policy_mode)
    error_message = "agentcore_gateway_policy_mode must be LOG_ONLY or ENFORCE."
  }
}

variable "agentcore_gateway_cedar_policies" {
  type        = map(string)
  description = "Cedar policy statements keyed by policy name, one statement each. {{gateway_arn}} is replaced by the gateway ARN."
  default     = {}
}

# ── Prompt Management ──────────────────────────────────────────────────────────

variable "create_prompts" {
  type        = bool
  description = "Whether to create Bedrock managed prompts (Prompt Management)"
  default     = false
}

variable "prompts" {
  type = map(object({
    description     = string
    model_id        = string
    template        = string
    input_variables = list(string)
    temperature     = optional(number, 0.0)
    top_p           = optional(number, 1.0)
    max_tokens      = optional(number, 1024)
  }))
  description = "Map of prompt name → prompt configuration. Each prompt is versioned and receives a 'default' variant."
  default     = {}
}

# ── Agent ──────────────────────────────────────────────────────────────────────

variable "create_agent" {
  type        = bool
  description = "Whether to create a Bedrock Agent with an alias"
  default     = false
}

variable "agent_foundation_model" {
  type        = string
  description = "Foundation model ID (or cross-region inference profile ARN) the agent uses for reasoning"
  default     = ""
}

variable "agent_instruction" {
  type        = string
  description = "System instruction that defines the agent's role, capabilities, and constraints"
  default     = ""
}

variable "agent_description" {
  type        = string
  description = "Human-readable description of the agent's purpose"
  default     = ""
}

variable "agent_alias_name" {
  type        = string
  description = "Name of the agent alias (used as the stable endpoint for invocations)"
  default     = "live"
}

variable "agent_session_ttl_seconds" {
  type        = number
  description = "Idle session timeout in seconds before the agent session is terminated"
  default     = 1800
}

variable "agent_allowed_model_arns" {
  type        = list(string)
  description = "Model ARNs the agent IAM role is allowed to invoke. Tighten per environment to enforce least privilege."
  default     = ["arn:aws:bedrock:*::foundation-model/*"]
}

variable "agent_action_groups" {
  type = map(object({
    description   = string
    lambda_arn    = string
    schema_bucket = string
    schema_key    = string
  }))
  description = "Map of action group name → configuration. Each action group wires a Lambda function to an OpenAPI schema stored in S3."
  default     = {}
}

# ── Flows ──────────────────────────────────────────────────────────────────────

variable "create_flows" {
  type        = bool
  description = "Whether to create Bedrock Flow resources. Requires AWS provider >= 5.82.0. Each flow gets the module's passthrough definition, and Terraform owns it: a definition edited in the console is reverted by the next apply."
  default     = false
}

variable "flows" {
  type = map(object({
    description = string
  }))
  description = "Map of flow name → configuration. One aws_bedrockagent_flow is created per entry."
  default     = {}
}

variable "flow_allowed_model_arns" {
  type        = list(string)
  description = "Model ARNs the flow execution role is allowed to invoke."
  default     = ["arn:aws:bedrock:*::foundation-model/*"]
}

# ── Provisioned Throughput ─────────────────────────────────────────────────────

variable "provisioned_throughput" {
  type = map(object({
    model_arn   = string
    model_units = number
  }))
  description = "Map of name → provisioned throughput configuration. WARNING: Incurs hourly cost from the moment of creation regardless of usage. Required for custom fine-tuned models."
  default     = {}
}

# ── Evaluation jobs ────────────────────────────────────────────────────────────

variable "create_evaluation" {
  type        = bool
  description = "Whether to create the Bedrock evaluation job role, the dataset and results bucket and its KMS key"
  default     = false
}

variable "evaluation_bucket_name" {
  type        = string
  description = "Name of the evaluation dataset and results bucket. Required when create_evaluation is true."
  default     = null
}

variable "evaluation_kms_alias" {
  type        = string
  description = "Alias of the KMS key that encrypts the evaluation bucket and is passed to CreateEvaluationJob as customerEncryptionKeyId"
  default     = "alias/bedrock-evaluations"
}

variable "evaluation_job_role_name" {
  type        = string
  description = "Name of the service role Bedrock assumes to run evaluation jobs"
  default     = "bedrock-evaluation-job"
}

variable "evaluation_object_expiration_days" {
  type        = number
  description = "Days after which every object in the evaluation bucket expires"
  default     = 30
}

variable "evaluation_model_arns" {
  type        = list(string)
  description = "Judge and generator model and inference profile ARNs the evaluation job role may invoke"
  default     = []
}
