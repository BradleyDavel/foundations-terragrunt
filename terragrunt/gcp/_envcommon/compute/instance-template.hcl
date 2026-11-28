locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-instance-template"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id  = local.project_vars.locals.gcp_project_id
  region      = local.region_vars.locals.gcp_region
  name_prefix = "instance-template"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # machine_type = "n1-standard-1"
  # spot = false
  # description = ""
  # instance_description = ""
  # min_cpu_platform = null
  # can_ip_forward = "false"
  # tags = []
  # labels = {}
  # preemptible = false
  # automatic_restart = true
  # maintenance_interval = null
  # on_host_maintenance = "MIGRATE"
  # spot_instance_termination_action = "STOP"
  # enable_nested_virtualization = false
  # threads_per_core = null
  # resource_policies = []
  # source_image = ""
  # source_image_family = "rocky-linux-9-optimized-gcp"
  # source_image_project = "rocky-linux-cloud"
  # disk_size_gb = "100"
  # disk_type = "pd-standard"
  # disk_labels = {}
  # disk_encryption_key = null
  # auto_delete = "true"
  # additional_disks = []
  # disk_resource_policies = []
  # network = ""
  # subnetwork = ""
  # subnetwork_project = ""
  # network_attachment = null
  # vlan = null
  # subnets = []
  # network_ip = ""
  # nic_type = null
  # stack_type = null
  # additional_networks_str = "[]"
  # additional_networks = []
  # total_egress_bandwidth_tier = "DEFAULT"
  # startup_script = ""
  # metadata = {}
  # service_account = null
  # create_service_account = true
  # service_account_project_roles = []
  # enable_shielded_vm = false
  # shielded_instance_config = {
  #     enable_secure_boot          = true
  #     enable_vtpm                 = true
  #     enable_integrity_monitoring = true
  #   }
  # enable_confidential_vm = false
  # confidential_instance_type = null
  # access_config = []
  # ipv6_access_config = []
  # gpu = null
  # alias_ip_range = null
  # resource_manager_tags = null
  # naming_context = {}
}
