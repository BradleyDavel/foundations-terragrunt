# Upstream: https://github.com/GoogleCloudPlatform/terraform-google-vertex-ai/tree/v9.0.1/modules/workbench
# Commit: 02dabf7c933d5db3e19b3ba20449c9916b66be14
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "vertex-ai-workbench")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                      = "../upstream/terraform-google-vertex-ai/modules/workbench"
  count                       = module.label.enabled ? 1 : 0
  name                        = module.label.id
  location                    = var.location
  project_id                  = var.project_id
  instance_owners             = var.instance_owners
  instance_id                 = var.instance_id
  labels                      = module.label.labels
  desired_state               = var.desired_state
  disable_proxy_access        = var.disable_proxy_access
  kms_key                     = var.kms_key
  disk_encryption             = var.disk_encryption
  disable_public_ip           = var.disable_public_ip
  metadata                    = var.metadata
  metadata_configs            = var.metadata_configs
  tags                        = var.tags
  enable_ip_forwarding        = var.enable_ip_forwarding
  machine_type                = var.machine_type
  accelerator_configs         = var.accelerator_configs
  boot_disk_size_gb           = var.boot_disk_size_gb
  boot_disk_type              = var.boot_disk_type
  data_disks                  = var.data_disks
  network_interfaces          = var.network_interfaces
  service_accounts            = var.service_accounts
  vm_image                    = var.vm_image
  container_image             = var.container_image
  shielded_instance_config    = var.shielded_instance_config
  enable_third_party_identity = var.enable_third_party_identity
  confidential_instance_type  = var.confidential_instance_type
}
