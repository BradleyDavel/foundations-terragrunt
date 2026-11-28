locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-private-service-connect"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id                   = local.project_vars.locals.gcp_project_id
  network_self_link            = "<network-self-link>"
  private_service_connect_ip   = "<private-endpoint-ip>"
  forwarding_rule_target       = "<service-attachment-self-link>"
  private_service_connect_name = "private-service-connect"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # dns_code = "dz"
  # forwarding_rule_name = "globalrule"
  # service_directory_namespace = null
  # service_directory_region = null
  # psc_global_access = false
  # universe_domain = "googleapis.com"
  # pkg_dev_domain = "pkg.dev"
  # enable_gcr_dns = true
  # naming_context = {}
}
