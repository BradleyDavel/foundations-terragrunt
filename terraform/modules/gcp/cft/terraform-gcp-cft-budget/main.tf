# Upstream: https://github.com/terraform-google-modules/terraform-google-project-factory/tree/v18.4.0/modules/budget
# Commit: eeda8a6ece829ceab899fbb528279bb4cff52ff7
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.display_name, try(var.naming_context.name, null), "budget")
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                           = "../upstream/terraform-google-project-factory/modules/budget"
  count                            = module.label.enabled ? 1 : 0
  billing_account                  = var.billing_account
  projects                         = var.projects
  amount                           = var.amount
  create_budget                    = var.create_budget
  display_name                     = module.label.id
  credit_types_treatment           = var.credit_types_treatment
  services                         = var.services
  calendar_period                  = var.calendar_period
  custom_period_start_date         = var.custom_period_start_date
  custom_period_end_date           = var.custom_period_end_date
  alert_spent_percents             = var.alert_spent_percents
  alert_spend_basis                = var.alert_spend_basis
  alert_pubsub_topic               = var.alert_pubsub_topic
  monitoring_notification_channels = var.monitoring_notification_channels
  labels                           = var.labels
}
