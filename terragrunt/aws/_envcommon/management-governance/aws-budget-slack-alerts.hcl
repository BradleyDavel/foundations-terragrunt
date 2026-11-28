locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-budget-slack-alerts"
}

inputs = {
  enabled                 = true
  create_sns_topic        = true
  manage_sns_topic_policy = false
  logging_level           = "ERROR"
}
