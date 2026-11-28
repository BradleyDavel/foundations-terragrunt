locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/fabric/terraform-gcp-fabric-api-gateway"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  region     = local.region_vars.locals.gcp_region
  spec       = "<openapi-specification>"
  api_id     = "api-gateway"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # iam = null
  # labels = null
  # service_account_create = false
  # service_account_email = null
  # naming_context = {}
}
