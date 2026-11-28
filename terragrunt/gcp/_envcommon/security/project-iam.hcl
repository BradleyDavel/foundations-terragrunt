locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-project-iam"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  projects = [local.project_vars.locals.gcp_project_id]

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # mode = "additive"
  # bindings = {}
  # conditional_bindings = []
  # naming_context = {}
}
