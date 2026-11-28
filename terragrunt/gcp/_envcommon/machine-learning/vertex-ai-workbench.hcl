locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-vertex-ai-workbench"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  location   = local.region_vars.locals.availability_zones[0]
  project_id = local.project_vars.locals.gcp_project_id
  name       = "vertex-ai-workbench"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # instance_owners = []
  # instance_id = null
  # labels = {}
  # desired_state = null
  # disable_proxy_access = false
  # kms_key = null
  # disk_encryption = "GMEK"
  # disable_public_ip = true
  # metadata = {}
  # metadata_configs = {}
  # tags = null
  # enable_ip_forwarding = false
  # machine_type = null
  # accelerator_configs = null
  # boot_disk_size_gb = 150
  # boot_disk_type = "PD_BALANCED"
  # data_disks = null
  # network_interfaces = null
  # service_accounts = null
  # vm_image = null
  # container_image = null
  # shielded_instance_config = null
  # enable_third_party_identity = null
  # confidential_instance_type = null
  # naming_context = {}
}
