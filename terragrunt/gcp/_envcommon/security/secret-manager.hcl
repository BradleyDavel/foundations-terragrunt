locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-secret-manager"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # secrets = []
  # user_managed_replication = {}
  # automatic_replication = {}
  # topics = {}
  # labels = {}
  # add_kms_permissions = []
  # add_pubsub_permissions = []
  # secret_accessors_list = []
  # version_destroy_ttl = null
  # naming_context = {}
}
