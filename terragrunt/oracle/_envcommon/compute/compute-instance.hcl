locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-compute-instance"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_ocid = local.compartment_vars.locals.oci_compartment_ocid
  source_ocid      = "<source-ocid>"
  subnet_ocids     = ["<subnet-ocids>"]
  shape            = "<compute-shape>"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # instance_timeout = "25m"
  # freeform_tags = null
  # defined_tags = null
  # ad_number = null
  # instance_count = 1
  # instance_display_name = null
  # instance_flex_memory_in_gbs = null
  # instance_flex_ocpus = null
  # instance_state = "RUNNING"
  # cloud_agent_plugins = {
  #     autonomous_linux        = "ENABLED"
  #     bastion                 = "ENABLED"
  #     block_volume_mgmt       = "DISABLED"
  #     custom_logs             = "ENABLED"
  #     management              = "DISABLED"
  #     monitoring              = "ENABLED"
  #     osms                    = "ENABLED"
  #     run_command             = "ENABLED"
  #     vulnerability_scanning  = "ENABLED"
  #     java_management_service = "DISABLED"
  #   }
  # baseline_ocpu_utilization = "BASELINE_1_1"
  # source_type = "image"
  # extended_metadata = {}
  # resource_platform = "linux"
  # ssh_authorized_keys = null
  # ssh_public_keys = null
  # user_data = null
  # assign_public_ip = false
  # hostname_label = ""
  # ipxe_script = null
  # private_ips = []
  # public_ip = "NONE"
  # public_ip_display_name = null
  # skip_source_dest_check = false
  # vnic_name = ""
  # primary_vnic_nsg_ids = null
  # attachment_type = "paravirtualized"
  # block_storage_sizes_in_gbs = []
  # boot_volume_backup_policy = "disabled"
  # boot_volume_size_in_gbs = null
  # preserve_boot_volume = false
  # use_chap = false
  # naming_context = {}
}
