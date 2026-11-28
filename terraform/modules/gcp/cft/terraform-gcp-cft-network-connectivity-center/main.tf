# Upstream: https://github.com/terraform-google-modules/terraform-google-network/tree/v18.3.1/modules/network-connectivity-center
# Commit: 91352bed3014ddbfb323d979b6413a90e7253acf
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.ncc_hub_name, try(var.naming_context.name, null), "network-connectivity-center")
  labels          = coalesce(var.ncc_hub_labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                  = "../upstream/terraform-google-network/modules/network-connectivity-center"
  count                   = module.label.enabled ? 1 : 0
  project_id              = var.project_id
  ncc_hub_name            = module.label.id
  ncc_hub_description     = var.ncc_hub_description
  ncc_hub_labels          = module.label.labels
  ncc_hub_preset_topology = var.ncc_hub_preset_topology
  ncc_hub_policy_mode     = var.ncc_hub_policy_mode
  ncc_groups              = var.ncc_groups
  export_psc              = var.export_psc
  vpc_spokes = { for key, spoke in var.vpc_spokes : key => merge(spoke, {
    group = spoke.group == null ? null : length(split("/", spoke.group)) > 1 ? spoke.group : "projects/${var.project_id}/locations/global/hubs/${module.label.id}/groups/${spoke.group}"
  }) }
  hybrid_spokes = { for key, spoke in var.hybrid_spokes : key => merge(spoke, {
    group = spoke.group == null ? null : length(split("/", spoke.group)) > 1 ? spoke.group : "projects/${var.project_id}/locations/global/hubs/${module.label.id}/groups/${spoke.group}"
  }) }
  router_appliance_spokes = { for key, spoke in var.router_appliance_spokes : key => merge(spoke, {
    group = spoke.group == null ? null : length(split("/", spoke.group)) > 1 ? spoke.group : "projects/${var.project_id}/locations/global/hubs/${module.label.id}/groups/${spoke.group}"
  }) }
  spoke_labels = var.spoke_labels
}
