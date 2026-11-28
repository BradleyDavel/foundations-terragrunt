locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-budget"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  billing_account = "<billing-account-id>"
  projects        = [local.project_vars.locals.gcp_project_id]
  amount          = 100
  display_name    = "budget"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # create_budget = true
  # credit_types_treatment = "INCLUDE_ALL_CREDITS"
  # services = null
  # calendar_period = null
  # custom_period_start_date = null
  # custom_period_end_date = null
  # alert_spent_percents = [0.5, 0.7, 1.0]
  # alert_spend_basis = "CURRENT_SPEND"
  # alert_pubsub_topic = null
  # monitoring_notification_channels = []
  # labels = {} # Billing filter, not resource metadata.
  # naming_context = {}
}
