locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-cost-anomaly-slack-alerts"
}

inputs = {
  enabled                      = true
  create_sns_topic             = true
  create_anomaly_subscription  = true
  notification_frequency       = "IMMEDIATE"
  anomaly_threshold            = 100
  anomaly_threshold_percentage = 50
  manage_sns_topic_policy      = false
  logging_level                = "ERROR"
}
