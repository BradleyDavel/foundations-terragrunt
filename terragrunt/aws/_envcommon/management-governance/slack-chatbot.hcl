locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-chatbot-slack-alerts"
}

inputs = {
  enabled       = true
  logging_level = "ERROR"
}
