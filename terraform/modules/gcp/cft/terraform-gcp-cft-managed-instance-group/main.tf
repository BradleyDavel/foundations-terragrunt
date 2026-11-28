# Upstream: https://github.com/terraform-google-modules/terraform-google-vm/tree/v15.4.1/modules/mig
# Commit: 781a3a1230d5a06499d3d7af96762302b5d812c6
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.hostname, try(var.naming_context.name, null), "managed-instance-group")
  labels          = coalesce(var.labels, {})
  id_length_limit = 40
  include_tenant  = false
}

module "resource" {
  source                           = "../upstream/terraform-google-vm/modules/mig"
  count                            = module.label.enabled ? 1 : 0
  project_id                       = var.project_id
  region                           = var.region
  mig_name                         = var.mig_name
  hostname                         = module.label.id
  target_size                      = var.target_size
  instance_template                = var.instance_template
  target_pools                     = var.target_pools
  distribution_policy_target_shape = var.distribution_policy_target_shape
  distribution_policy_zones        = var.distribution_policy_zones
  stateful_disks                   = var.stateful_disks
  stateful_ips                     = var.stateful_ips
  update_policy                    = var.update_policy
  health_check_name                = var.health_check_name
  health_check                     = var.health_check
  autoscaler_name                  = var.autoscaler_name
  autoscaling_enabled              = var.autoscaling_enabled
  max_replicas                     = var.max_replicas
  min_replicas                     = var.min_replicas
  cooldown_period                  = var.cooldown_period
  autoscaling_mode                 = var.autoscaling_mode
  autoscaling_cpu                  = var.autoscaling_cpu
  autoscaling_metric               = var.autoscaling_metric
  autoscaling_lb                   = var.autoscaling_lb
  scaling_schedules                = var.scaling_schedules
  autoscaling_scale_in_control     = var.autoscaling_scale_in_control
  named_ports                      = var.named_ports
  wait_for_instances               = var.wait_for_instances
  mig_timeouts                     = var.mig_timeouts
  labels                           = module.label.labels
}
