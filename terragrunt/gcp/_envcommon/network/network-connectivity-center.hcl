locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-network-connectivity-center"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id   = local.project_vars.locals.gcp_project_id
  ncc_hub_name = "network-connectivity-center"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # ncc_hub_description = null
  # ncc_hub_labels = {}
  # ncc_hub_preset_topology = null
  # ncc_hub_policy_mode = "PRESET"
  # ncc_groups = {}
  # export_psc = false
  # vpc_spokes = {}
  # hybrid_spokes = {}
  # router_appliance_spokes = {}
  # spoke_labels = {}
  # naming_context = {}
}
