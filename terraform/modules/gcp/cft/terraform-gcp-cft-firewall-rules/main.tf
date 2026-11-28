# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1/modules/firewall-rules
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), "firewall-rules")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source        = "../upstream/terraform-google-network/modules/firewall-rules"
  count         = module.label.enabled ? 1 : 0
  project_id    = var.project_id
  network_name  = var.network_name
  rules         = var.rules
  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules
}
