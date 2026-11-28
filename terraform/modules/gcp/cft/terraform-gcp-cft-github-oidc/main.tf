# Upstream: https://github.com/terraform-google-modules/terraform-google-github-actions-runners/tree/v6.0.0/modules/gh-oidc
# Commit: 841e5fcca40340880407912dfc7b4e2037921cf3
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.pool_id, try(var.naming_context.name, null), "github-oidc")
  id_length_limit = 32
  include_tenant  = false
}

module "resource" {
  source                = "../upstream/terraform-google-github-actions-runners/modules/gh-oidc"
  count                 = module.label.enabled ? 1 : 0
  project_id            = var.project_id
  pool_id               = module.label.id
  pool_display_name     = var.pool_display_name
  pool_description      = var.pool_description
  provider_id           = var.provider_id
  issuer_uri            = var.issuer_uri
  provider_display_name = var.provider_display_name
  provider_description  = var.provider_description
  attribute_condition   = var.attribute_condition
  attribute_mapping     = var.attribute_mapping
  allowed_audiences     = var.allowed_audiences
  sa_mapping            = var.sa_mapping
}
