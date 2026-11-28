locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-ai-services"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  kind      = "AIServices"
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  sku_name  = "<sku-name>"
  name      = "ai"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # allow_project_management = false
  # aml_workspace = null
  # associated_projects = []
  # cognitive_deployments = {}
  # custom_question_answering_search_service_id = null
  # custom_question_answering_search_service_key = null
  # custom_subdomain_name = null
  # customer_managed_key = null
  # default_project = null
  # deployment_serialization_enabled = true
  # diagnostic_settings = {}
  # dynamic_throttling_enabled = false
  # enable_telemetry = true
  # fqdns = []
  # is_hsm_key = false
  # local_auth_enabled = null
  # lock = null
  # managed_identities = {}
  # metrics_advisor_aad_client_id = null
  # metrics_advisor_aad_tenant_id = null
  # metrics_advisor_super_user_name = null
  # metrics_advisor_website_name = null
  # network_acls = null
  # network_injections = null
  # outbound_network_access_restricted = null
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # public_network_access_enabled = true
  # qna_runtime_endpoint = null
  # rai_monitor_config = null
  # rai_policies = {}
  # retry = null
  # role_assignments = {}
  # storage = null
  # tags = null
  # timeouts = null
  # context = {}
}
