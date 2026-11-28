# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-vertex-ai/tree/v9.0.1/modules/agent-engine
# Commit: 02dabf7c933d5db3e19b3ba20449c9916b66be14
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "vertex-ai-agent-engine")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source       = "../upstream/terraform-google-vertex-ai/modules/agent-engine"
  count        = module.label.enabled ? 1 : 0
  display_name = module.label.id
  project_id   = var.project_id
  region       = var.region
  description  = var.description
  kms_key_name = var.kms_key_name
  spec         = var.spec
}
