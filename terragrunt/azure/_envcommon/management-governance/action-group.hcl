locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-action-group"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location   = local.region_vars.locals.azure_region
  parent_id  = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  short_name = "alerts"
  name       = "alerts"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # arm_role_receivers = {}
  # automation_runbook_receivers = {}
  # azure_app_push_receivers = {}
  # azure_function_receivers = {}
  # email_receivers = {}
  # event_hub_receivers = {}
  # itsm_receivers = {}
  # logic_app_receivers = {}
  # sms_receivers = {}
  # voice_receivers = {}
  # webhook_receivers = {}
  # enable_telemetry = true
  # enabled = true
  # ignore_body_changes = {}
  # lock = null
  # resource_types = {}
  # retry = null
  # role_assignments = {}
  # tags = null
  # timeouts = null
  # context = {}
}
