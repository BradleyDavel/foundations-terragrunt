locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-vertex-ai-agent-engine"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id   = local.project_vars.locals.gcp_project_id
  region       = local.region_vars.locals.gcp_region
  display_name = "vertex-ai-agent-engine"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # description = null
  # kms_key_name = null
  # spec = null
  # naming_context = {}
}
