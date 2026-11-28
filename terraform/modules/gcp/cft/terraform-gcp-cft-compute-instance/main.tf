# Upstream: https://github.com/terraform-google-modules/terraform-google-vm/tree/v15.4.1/modules/compute_instance
# Commit: 781a3a1230d5a06499d3d7af96762302b5d812c6
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.hostname, try(var.naming_context.name, null), "compute-instance")
  labels          = coalesce(var.labels, {})
  id_length_limit = 40
  include_tenant  = false
}

module "resource" {
  source                    = "../upstream/terraform-google-vm/modules/compute_instance"
  count                     = module.label.enabled ? 1 : 0
  project_id                = var.project_id
  network                   = var.network
  subnetwork                = var.subnetwork
  subnetwork_project        = var.subnetwork_project
  hostname                  = module.label.id
  add_hostname_suffix       = var.add_hostname_suffix
  static_ips                = var.static_ips
  access_config             = var.access_config
  ipv6_access_config        = var.ipv6_access_config
  num_instances             = var.num_instances
  instance_template         = var.instance_template
  region                    = var.region
  zone                      = var.zone
  hostname_suffix_separator = var.hostname_suffix_separator
  deletion_protection       = var.deletion_protection
  alias_ip_ranges           = var.alias_ip_ranges
  resource_policies         = var.resource_policies
  labels                    = module.label.labels
  resource_manager_tags     = var.resource_manager_tags
}
