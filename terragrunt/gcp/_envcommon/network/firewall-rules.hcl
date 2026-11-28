locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-firewall-rules"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id   = local.project_vars.locals.gcp_project_id
  network_name = "<network-name>"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # rules = []
  # ingress_rules = []
  # egress_rules = []
  # naming_context = {}
}
