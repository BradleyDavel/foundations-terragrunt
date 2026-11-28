locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/avm/terraform-azure-avm-virtual-machine"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location            = local.region_vars.locals.azure_region
  resource_group_name = "<resource-group-name>"
  zone                = local.region_vars.locals.availability_zones[0]
  name                = "vm"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # admin_password = null
  # admin_ssh_keys = []
  # admin_username = "azureuser"
  # disable_password_authentication = true
  # generate_admin_password_or_ssh_key = true
  # generated_secrets_key_vault_secret_config = null
  # account_credentials = {}
  # additional_unattend_contents = []
  # allow_extension_operations = true
  # availability_set_resource_id = null
  # azure_backup_configurations = {}
  # boot_diagnostics = false
  # boot_diagnostics_storage_account_uri = null
  # bypass_platform_safety_checks_on_user_schedule_enabled = false
  # capacity_reservation_group_resource_id = null
  # computer_name = null
  # custom_data = null
  # data_disk_existing_disks = {}
  # data_disk_managed_disks = {}
  # dedicated_host_group_resource_id = null
  # dedicated_host_resource_id = null
  # diagnostic_settings = {}
  # disk_controller_type = null
  # edge_zone = null
  # enable_automatic_updates = true
  # enable_telemetry = true
  # encryption_at_host_enabled = true
  # eviction_policy = null
  # extensions = {}
  # extensions_time_budget = "PT1H30M"
  # gallery_applications = {}
  # hotpatching_enabled = false
  # license_type = null
  # lock = null
  # maintenance_configuration_resource_ids = {}
  # managed_identities = {}
  # max_bid_price = -1
  # network_interfaces = {
  # ipconfig_1 = {
  # name = "default-ipv4-ipconfig"
  # ip_configurations = {
  # ip_config_1 = {
  # name                                                        = "ipv4-ipconfig"
  # private_ip_address                                          = null
  # private_ip_address_version                                  = "IPv4"
  # private_ip_address_allocation                               = "Dynamic"
  # private_ip_subnet_resource_id                               = null
  # public_ip_address_resource_id                               = null
  # is_primary_ipconfiguration                                  = true
  # gateway_load_balancer_frontend_ip_configuration_resource_id = null
  # }
  # }
  # dns_servers                    = null
  # accelerated_networking_enabled = true
  # ip_forwarding_enabled          = false
  # internal_dns_name_label        = null
  # tags                           = null
  # } }
  # os_disk = {
  # caching              = "ReadWrite"
  # storage_account_type = "Premium_LRS"
  # }
  # os_disk_attach_mode = false
  # os_managed_disk_id = null
  # os_type = "Windows"
  # patch_assessment_mode = "ImageDefault"
  # patch_mode = null
  # plan = null
  # platform_fault_domain = null
  # priority = "Regular"
  # provision_vm_agent = true
  # proximity_placement_group_resource_id = null
  # public_ip_configuration_details = {
  # allocation_method       = "Static"
  # ddos_protection_mode    = "VirtualNetworkInherited"
  # idle_timeout_in_minutes = 30
  # ip_version              = "IPv4"
  # sku_tier                = "Regional"
  # sku                     = "Standard"
  # }
  # reboot_setting = null
  # role_assignments = {}
  # role_assignments_system_managed_identity = {}
  # run_commands = {}
  # run_commands_secrets = {}
  # secrets = []
  # secure_boot_enabled = null
  # shutdown_schedules = {}
  # sku_size = "Standard_D2ds_v5"
  # source_image_reference = {
  # publisher = "MicrosoftWindowsServer"
  # offer     = "WindowsServer"
  # sku       = "2022-datacenter-g2"
  # version   = "latest"
  # }
  # source_image_resource_id = null
  # tags = null
  # termination_notification = null
  # timeouts = {}
  # timezone = null
  # user_data = null
  # virtual_machine_scale_set_resource_id = null
  # vm_additional_capabilities = null
  # vtpm_enabled = null
  # winrm_listeners = []
  # context = {}
}
