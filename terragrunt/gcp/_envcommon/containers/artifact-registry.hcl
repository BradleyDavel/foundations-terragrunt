locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-artifact-registry"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id    = local.project_vars.locals.gcp_project_id
  location      = local.region_vars.locals.gcp_region
  format        = "DOCKER"
  repository_id = "artifact-registry"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # mode = "STANDARD_REPOSITORY"
  # description = null
  # labels = {}
  # kms_key_name = null
  # docker_config = null
  # maven_config = null
  # virtual_repository_config = null
  # remote_repository_config = null
  # cleanup_policy_dry_run = false
  # cleanup_policies = {}
  # enable_vpcsc_policy = false
  # vpcsc_policy = "ALLOW"
  # members = {}
  # naming_context = {}
}
