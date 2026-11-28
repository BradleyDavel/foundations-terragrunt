locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/fabric/terraform-gcp-fabric-certificate-manager"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # certificates = {}
  # dns_authorizations = {}
  # issuance_configs = {}
  # map = null
  # naming_context = {}
}
