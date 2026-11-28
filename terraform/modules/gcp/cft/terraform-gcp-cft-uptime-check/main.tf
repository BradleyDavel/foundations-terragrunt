# Upstream: https://github.com/terraform-google-modules/terraform-google-cloud-operations/tree/v0.7.0/modules/simple-uptime-check
# Commit: 6d6b611d391284668b6d7eb5a51282c17c4f7eef
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.uptime_check_display_name, try(var.naming_context.name, null), "uptime-check")
  labels          = coalesce(var.alert_policy_user_labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                           = "../upstream/terraform-google-cloud-operations/modules/simple-uptime-check"
  count                            = module.label.enabled ? 1 : 0
  project_id                       = var.project_id
  uptime_check_display_name        = module.label.id
  protocol                         = var.protocol
  timeout                          = var.timeout
  period                           = var.period
  content                          = var.content
  matcher                          = var.matcher
  json_path_matcher                = var.json_path_matcher
  path                             = var.path
  port                             = var.port
  headers                          = var.headers
  body                             = var.body
  auth_info                        = var.auth_info
  accepted_response_status_values  = var.accepted_response_status_values
  accepted_response_status_classes = var.accepted_response_status_classes
  mask_headers                     = var.mask_headers
  request_method                   = var.request_method
  content_type                     = var.content_type
  validate_ssl                     = var.validate_ssl
  selected_regions                 = var.selected_regions
  checker_type                     = var.checker_type
  resource_group                   = var.resource_group
  monitored_resource               = var.monitored_resource
  alert_policy_display_name        = var.alert_policy_display_name
  enabled                          = var.enabled
  alert_policy_combiner            = var.alert_policy_combiner
  condition_display_name           = var.condition_display_name
  condition_threshold_value        = var.condition_threshold_value
  condition_threshold_duration     = var.condition_threshold_duration
  condition_threshold_comparison   = var.condition_threshold_comparison
  condition_threshold_filter       = var.condition_threshold_filter
  aggregations                     = var.aggregations
  condition_threshold_trigger      = var.condition_threshold_trigger
  notification_rate_limit_period   = var.notification_rate_limit_period
  auto_close                       = var.auto_close
  notification_channel_strategy    = var.notification_channel_strategy
  alert_policy_user_labels         = module.label.labels
  notification_channels            = var.notification_channels
  existing_notification_channels   = var.existing_notification_channels
}
