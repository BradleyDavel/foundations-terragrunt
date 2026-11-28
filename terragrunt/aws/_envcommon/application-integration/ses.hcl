locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ses"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

inputs = {
  # The shared account owns domain DNS, including DKIM, verification and MAIL FROM records.
  name   = "ses"
  domain = "domain.ai"

  zone_id           = ""
  verify_domain     = false
  verify_dkim       = false
  create_spf_record = false

  # custom_from_subdomain is not set — domain.ai MX is managed by Google
  # Workspace, so we use the default amazonses.com return-path. SPF already
  # includes amazonses.com in the root TXT record.
  custom_from_subdomain = []

  email_identity = ""

  # ---------------------------------------------------------------------------
  # IAM user + group for SMTP / API access
  # ---------------------------------------------------------------------------
  ses_user_enabled  = true
  ses_group_enabled = true
  ses_group_path    = "/ses/"

  iam_permissions = [
    "ses:SendEmail",
    "ses:SendRawEmail",
    "ses:GetSendQuota",
    "ses:GetSendStatistics",
  ]
  iam_allowed_resources  = ["*"]
  iam_access_key_max_age = 7776000 # 90 days

  # ---------------------------------------------------------------------------
  # SMTP credentials stored in Secrets Manager
  # ---------------------------------------------------------------------------
  smtp_secret_enabled                 = true
  smtp_secret_recovery_window_in_days = 0
  aws_profile                         = local.account_vars.locals.aws_profile
  aws_region                          = local.region_vars.locals.aws_region
}
