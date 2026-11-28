locals {
  azure_subscription_name = "Shared Subscription"
  azure_subscription_id   = "<subscription-id>"
  azure_tenant_id         = "<tenant-id>"

  # Existing state storage in the shared subscription; replace before init.
  state_resource_group_name  = "<state-resource-group>"
  state_storage_account_name = "<state-storage-account>"
  state_container_name       = "tfstate"
}
