locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-private-service-access"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id   = local.project_vars.locals.gcp_project_id
  network_id   = "<network-id>"
  address_name = "private-service-access"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # prefix_length = 16
  # naming_context = {}
}
