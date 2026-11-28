locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-cloud-router"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  network    = "<network-name-or-self-link>"
  project_id = local.project_vars.locals.gcp_project_id
  region     = local.region_vars.locals.gcp_region
  name       = "cloud-router"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # description = null
  # encrypted_interconnect_router = false
  # bgp = null
  # nats = []
  # naming_context = {}
}
