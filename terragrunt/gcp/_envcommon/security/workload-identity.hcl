locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-workload-identity"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location   = local.region_vars.locals.gcp_region
  project_id = local.project_vars.locals.gcp_project_id
  name       = "workload-identity"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # gcp_sa_name = null
  # use_existing_gcp_sa = false
  # cluster_name = ""
  # k8s_sa_name = null
  # k8s_sa_project_id = null
  # namespace = "default"
  # use_existing_k8s_sa = false
  # annotate_k8s_sa = true
  # automount_service_account_token = false
  # image_pull_secrets = []
  # roles = []
  # impersonate_service_account = ""
  # use_existing_context = false
  # module_depends_on = []
  # additional_projects = {}
  # gcp_sa_display_name = null
  # gcp_sa_description = null
  # gcp_sa_create_ignore_already_exists = null
  # naming_context = {}
}
