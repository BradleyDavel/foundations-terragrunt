locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-pubsub"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  topic      = "pubsub"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # pubsub_svc_account_email = null
  # create_topic = true
  # create_subscriptions = true
  # topic_labels = {}
  # push_subscriptions = []
  # pull_subscriptions = []
  # bigquery_subscriptions = []
  # cloud_storage_subscriptions = []
  # subscription_labels = {}
  # topic_message_retention_duration = null
  # message_storage_policy = {}
  # topic_kms_key_name = null
  # grant_bigquery_project_roles = true
  # grant_cloud_storage_project_roles = true
  # grant_token_creator = true
  # schema = null
  # naming_context = {}
}
