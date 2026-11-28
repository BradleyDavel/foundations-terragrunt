locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-storage-account"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location  = local.region_vars.locals.azure_region
  parent_id = "/subscriptions/${local.subscription_vars.locals.azure_subscription_id}/resourceGroups/<resource-group-name>"
  name      = "website"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # blob_properties = null
  # containers = {}
  # immutability_policy = null
  # is_hns_enabled = null
  # storage_data_lake_gen2_filesystems = {}
  # diagnostic_settings_blob = {}
  # diagnostic_settings_file = {}
  # diagnostic_settings_queue = {}
  # diagnostic_settings_storage_account = {}
  # diagnostic_settings_table = {}
  # file_service_properties = null
  # storage_management_policy_rule = {}
  # storage_management_policy_timeouts = null
  # queue_encryption_key_type = null
  # queues = {}
  # queue_properties = null
  # azure_files_authentication = null
  # large_file_share_enabled = null
  # shares = {}
  # access_tier = "Hot"
  # account_kind = "StorageV2"
  # account_replication_type = "ZRS"
  # account_sku_name = "Standard_ZRS"
  # account_tier = "Standard"
  # allow_nested_items_to_be_public = false
  # allowed_copy_scope = null
  # cross_tenant_replication_enabled = false
  # custom_domain = null
  # default_to_oauth_authentication = null
  # edge_zone = null
  # https_traffic_only_enabled = true
  # infrastructure_encryption_enabled = false
  # local_user = {}
  # local_user_enabled = false
  # min_tls_version = "TLS1_2"
  # network_rules = {}
  # nfsv3_enabled = false
  # provisioned_billing_model_version = null
  # public_network_access_enabled = false
  # routing = null
  # sas_policy = null
  # sftp_enabled = false
  # shared_access_key_enabled = false
  static_website = { site = { index_document = "index.html", error_404_document = "404.html" } }
  # table_encryption_key_type = null
  # tables = {}
  # table_properties = null
  # table_service_cors_propagation_wait = "2m"
  # customer_managed_key = null
  # enable_telemetry = true
  # lock = null
  # managed_identities = {}
  # private_endpoints = {}
  # private_endpoints_manage_dns_zone_group = true
  # resource_types = {}
  # retry = {}
  # role_assignment_definition_lookup_enabled = true
  # role_assignments = {}
  # tags = null
  # timeouts = null
  # context = {}
}
