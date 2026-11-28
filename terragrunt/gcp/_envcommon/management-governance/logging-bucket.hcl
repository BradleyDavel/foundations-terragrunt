locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/fabric/terraform-gcp-fabric-logging-bucket"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  parent = local.project_vars.locals.gcp_project_id
  name   = "logging-bucket"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # context = {} # Native Fabric resource references.
  # description = null
  # kms_key_name = null
  # location = "global"
  # locked = null
  # log_analytics = {}
  # parent_type = "project"
  # retention = 30
  # tag_bindings = {}
  # views = {}
  # naming_context = {}
}
