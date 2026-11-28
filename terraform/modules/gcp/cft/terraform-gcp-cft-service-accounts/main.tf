# Upstream: https://github.com/terraform-google-modules/terraform-google-service-accounts/tree/v5.1.0
# Commit: 570caafff32d2cdbaee61069c2d209d6bfc9968e
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.prefix, try(var.naming_context.name, null), "service-accounts")
  id_length_limit = 18
  include_tenant  = false
}

module "resource" {
  source             = "../upstream/terraform-google-service-accounts"
  count              = module.label.enabled ? 1 : 0
  project_id         = var.project_id
  prefix             = module.label.id
  names              = var.names
  project_roles      = var.project_roles
  grant_billing_role = var.grant_billing_role
  billing_account_id = var.billing_account_id
  grant_xpn_roles    = var.grant_xpn_roles
  org_id             = var.org_id
  generate_keys      = var.generate_keys
  display_name       = var.display_name
  description        = var.description
  descriptions       = var.descriptions
  disabled           = var.disabled
}
