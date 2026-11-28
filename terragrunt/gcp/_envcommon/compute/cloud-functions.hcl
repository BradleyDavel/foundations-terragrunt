locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-cloud-functions"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id    = local.project_vars.locals.gcp_project_id
  location      = local.region_vars.locals.gcp_region
  runtime       = "<function-runtime>"
  entrypoint    = "<entry-point>"
  function_name = "cloud-functions"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # function_location = null
  # description = null
  # labels = null
  # build_env_variables = null
  # worker_pool = null
  # docker_repository = null
  # storage_source = null
  # repo_source = null
  # event_trigger = null
  # service_config = {}
  # members = {}
  # build_service_account = null
  # naming_context = {}
}
