locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-kubernetes-cluster"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "aks"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # agent_pools = {}
  # maintenanceconfiguration = {}
  # alert_email = null
  # onboard_alerts = false
  # onboard_monitoring = false
  # prometheus_workspace_id = null
  # namespace = {}
  # aad_profile = null
  # addon_profile_azure_policy = {
  # enabled = false
  # }
  # addon_profile_confidential_computing = null
  # addon_profile_ingress_application_gateway = null
  # addon_profile_key_vault_secrets_provider = null
  # addon_profile_oms_agent = null
  # addon_profiles_extra = {}
  # agentpool_timeouts = null
  # ai_toolchain_operator_profile = null
  # api_server_access_profile = null
  # auto_scaler_profile = null
  # auto_upgrade_profile = null
  # azure_monitor_profile = null
  # bootstrap_profile = null
  # cluster_timeouts = null
  # create_agentpools_before_destroy = false
  # default_agent_pool = {}
  # diagnostic_settings = {}
  # disable_local_accounts = false
  # disk_encryption_set_id = null
  # dns_prefix = null
  # enable_rbac = null
  # enable_telemetry = true
  # extended_location = null
  # fqdn_subdomain = null
  # hosted_system_profile = null
  # http_proxy_config = null
  # identity_profile = null
  # ignore_body_changes = {}
  # ingress_profile = null
  # kind = null
  # kube_proxy_config = null
  # kubernetes_version = null
  # linux_profile = null
  # lock = null
  # managed_identities = {
  # system_assigned = true
  # }
  # metrics_profile = null
  # network_profile = null
  # node_provisioning_profile = null
  # node_resource_group = null
  # node_resource_group_profile = null
  # oidc_issuer_profile = null
  # pod_identity_profile = null
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # private_link_resources = null
  # public_network_access = null
  # resource_types = {}
  # retry = null
  # role_assignments = {}
  # security_profile = null
  # service_mesh_profile = null
  # service_principal_profile = null
  # sku = null
  # storage_profile = null
  # support_plan = null
  # tags = null
  # timeouts = null
  # upgrade_settings = null
  # windows_profile = null
  # windows_profile_password = null
  # windows_profile_password_version = null
  # workload_auto_scaler_profile = null
  # context = {}
}
