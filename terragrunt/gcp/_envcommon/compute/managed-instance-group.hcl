locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-managed-instance-group"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id        = local.project_vars.locals.gcp_project_id
  region            = local.region_vars.locals.gcp_region
  instance_template = "<instance-template-self-link>"
  hostname          = "managed-instance-group"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # mig_name = ""
  # target_size = 1
  # target_pools = []
  # distribution_policy_target_shape = null
  # distribution_policy_zones = []
  # stateful_disks = []
  # stateful_ips = []
  # update_policy = []
  # health_check_name = ""
  # health_check = {
  #     type                = ""
  #     initial_delay_sec   = 30
  #     check_interval_sec  = 30
  #     healthy_threshold   = 1
  #     timeout_sec         = 10
  #     unhealthy_threshold = 5
  #     response            = ""
  #     proxy_header        = "NONE"
  #     port                = 80
  #     request             = ""
  #     request_path        = "/"
  #     host                = ""
  #     enable_logging      = false
  #   }
  # autoscaler_name = ""
  # autoscaling_enabled = "false"
  # max_replicas = 10
  # min_replicas = 2
  # cooldown_period = 60
  # autoscaling_mode = null
  # autoscaling_cpu = []
  # autoscaling_metric = []
  # autoscaling_lb = []
  # scaling_schedules = []
  # autoscaling_scale_in_control = {
  #     fixed_replicas   = null
  #     percent_replicas = null
  #     time_window_sec  = null
  #   }
  # named_ports = []
  # wait_for_instances = "false"
  # mig_timeouts = {
  #     create = "5m"
  #     update = "5m"
  #     delete = "15m"
  #   }
  # labels = {}
  # naming_context = {}
}
