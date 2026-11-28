locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-uptime-check"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id                = local.project_vars.locals.gcp_project_id
  protocol                  = "HTTPS"
  uptime_check_display_name = "uptime-check"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # timeout = "10s"
  # period = "60s"
  # content = null
  # matcher = "CONTAINS_STRING"
  # json_path_matcher = null
  # path = "/"
  # port = null
  # headers = {}
  # body = null
  # auth_info = null
  # accepted_response_status_values = []
  # accepted_response_status_classes = []
  # mask_headers = false
  # request_method = "GET"
  # content_type = null
  # validate_ssl = true
  # selected_regions = []
  # checker_type = "STATIC_IP_CHECKERS"
  # resource_group = null
  # monitored_resource = null
  # alert_policy_display_name = ""
  # enabled = true
  # alert_policy_combiner = "OR"
  # condition_display_name = ""
  # condition_threshold_value = 1
  # condition_threshold_duration = "60s"
  # condition_threshold_comparison = "COMPARISON_GT"
  # condition_threshold_filter = ""
  # aggregations = {
  #     alignment_period     = "1200s"
  #     per_series_aligner   = "ALIGN_NEXT_OLDER"
  #     group_by_fields      = ["resource.label.*"]
  #     cross_series_reducer = "REDUCE_COUNT_FALSE"
  #   }
  # condition_threshold_trigger = {
  #     percent = null
  #     count   = 1
  #   }
  # notification_rate_limit_period = null
  # auto_close = null
  # notification_channel_strategy = null
  # alert_policy_user_labels = {}
  # notification_channels = []
  # existing_notification_channels = []
  # naming_context = {}
}
