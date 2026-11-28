locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-storage-bucket"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  location   = local.region_vars.locals.gcp_region
  name       = "storage-bucket"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # force_destroy = false
  # iam_members = []
  # storage_class = null
  # labels = null
  # bucket_policy_only = true
  # versioning = true
  # autoclass = false
  # hierarchical_namespace = false
  # retention_policy = null
  # custom_placement_config = null
  # cors = []
  # encryption = null
  # lifecycle_rules = []
  # log_bucket = null
  # log_object_prefix = null
  # website = {}
  # public_access_prevention = "inherited"
  # soft_delete_policy = {}
  # internal_encryption_config = {}
  # ip_filter = null
  # naming_context = {}
}
