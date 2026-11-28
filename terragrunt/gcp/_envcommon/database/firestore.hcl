locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/fabric/terraform-gcp-fabric-firestore"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  database = {
    name        = null # Generate a distinct database name from naming_context.
    location_id = local.region_vars.locals.gcp_region
    type        = "FIRESTORE_NATIVE"
  }
  project_id = local.project_vars.locals.gcp_project_id

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # backup_schedule = null
  # database_create = true
  # documents = {}
  # fields = {}
  # indexes = {}
  # naming_context = {}
}
