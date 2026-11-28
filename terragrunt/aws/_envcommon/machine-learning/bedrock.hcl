locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-bedrock"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

terraform {
  source = local.base_source_url
}

inputs = {
  # Default: no models enabled (override per environment)
  enabled_models = []

  # Create inference profiles for cost tracking
  create_inference_profiles = true

  # ── All new features default OFF — environments opt in ────────────────────
  create_guardrail              = false
  create_knowledge_base         = false
  create_data_automation_bucket = false
  create_prompts                = false
  create_agent                  = false
  create_flows                  = false

  # Default empty collections for optional features
  guardrail_denied_topics   = []
  guardrail_pii_entities    = []
  guardrail_regex_patterns  = []
  guardrail_content_filters = []
  guardrail_blocked_words   = []

  prompts                = {}
  agent_action_groups    = {}
  flows                  = {}
  provisioned_throughput = {}
}
