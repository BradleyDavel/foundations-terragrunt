locals {
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/management-governance/slack-chatbot.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

dependency "cost_anomaly" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/management-governance/cost-anomaly-slack-alerts"

  mock_outputs_allowed_terraform_commands = ["validate", "render", "plan"]
  mock_outputs = {
    sns_topic_arn = "arn:aws:sns:eu-west-2:042545046417:cost-alerts-slack"
  }
}

dependency "budgets" {
  config_path = "${dirname(find_in_parent_folders("environment.hcl"))}/management-governance/aws-budget-slack-alerts"

  mock_outputs_allowed_terraform_commands = ["validate", "render", "plan"]
  mock_outputs = {
    sns_topic_arn = "arn:aws:sns:eu-west-2:042545046417:aws-budget-slack-alerts"
  }
}

inputs = {}
