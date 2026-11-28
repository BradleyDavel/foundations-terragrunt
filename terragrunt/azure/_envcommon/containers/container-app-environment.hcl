locals {
  base_source_url = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-container-app-environment"
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  name                = "container-app-environment"
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"

  vnet_configuration = {
    infrastructure_subnet_id = "<container-apps-infrastructure-subnet-id>"
    internal                 = true
  }
  public_network_access = "Disabled"

  # Optional inputs retain module defaults; root.hcl supplies context.
  # java_components = {}
  # storages = {}
  # http_route_configs = {}
  # managed_certificates = {}
  # dapr_components = {}
  # app_insights_configuration = null
  # app_logs_configuration = null
  # availability_zones = null
  # certificate_password = null
  # certificate_password_version = null
  # certificate_value = null
  # certificate_value_version = null
  # connection_string = null
  # connection_string_version = null
  # custom_domain_certificate_key_vault_identity = null
  # custom_domain_certificate_key_vault_url = null
  # custom_domain_certificate_password = null
  # custom_domain_certificate_value = null
  # custom_domain_configuration = null
  # custom_domain_dns_suffix = null
  # dapr_ai_connection_string = null
  # dapr_ai_connection_string_version = null
  # dapr_ai_instrumentation_key = null
  # dapr_ai_instrumentation_key_version = null
  # dapr_application_insights_connection_string = null
  # dapr_configuration = null
  # diagnostic_settings = {}
  # disk_encryption_configuration = null
  # enable_telemetry = true
  # ignore_body_changes = {}
  # infrastructure_resource_group = null
  # infrastructure_resource_group_name = null
  # infrastructure_subnet_id = null
  # ingress_configuration = null
  # internal_load_balancer_enabled = null
  # keda_configuration = null
  # key = null
  # key_version = null
  # kind = null
  # lock = null
  # log_analytics_workspace = null
  # log_analytics_workspace_customer_id = null
  # log_analytics_workspace_destination = null
  # log_analytics_workspace_primary_shared_key = null
  # managed_identities = {}
  # open_telemetry_configuration = null
  # parent_id = null
  # peer_authentication = null
  # peer_authentication_enabled = null
  # peer_traffic_configuration = null
  # peer_traffic_encryption_enabled = null
  # public_network_access_enabled = null
  # resource_types = {}
  # retry = {}
  # role_assignments = {}
  # shared_key = null
  # shared_key_version = null
  # tags = null
  # timeouts = null
  # workload_profile = null
  # workload_profiles = null
  # zone_redundancy_enabled = null
  # zone_redundant = true
  # context = {}
  # dot_net_components = {}
  # certificates = {}
  # dapr_subscriptions = {}
  # maintenance_configurations = {}
}
