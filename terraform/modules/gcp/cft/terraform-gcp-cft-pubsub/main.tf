# Upstream: https://github.com/terraform-google-modules/terraform-google-pubsub/tree/v8.9.1
# Commit: ff4789090504c5eee08cc861b398d4de76470e0b
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.topic, try(var.naming_context.name, null), "pubsub")
  labels          = coalesce(var.topic_labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                            = "../upstream/terraform-google-pubsub"
  count                             = module.label.enabled ? 1 : 0
  project_id                        = var.project_id
  pubsub_svc_account_email          = var.pubsub_svc_account_email
  topic                             = module.label.id
  create_topic                      = var.create_topic
  create_subscriptions              = var.create_subscriptions
  topic_labels                      = module.label.labels
  push_subscriptions                = var.push_subscriptions
  pull_subscriptions                = var.pull_subscriptions
  bigquery_subscriptions            = var.bigquery_subscriptions
  cloud_storage_subscriptions       = var.cloud_storage_subscriptions
  subscription_labels               = var.subscription_labels
  topic_message_retention_duration  = var.topic_message_retention_duration
  message_storage_policy            = var.message_storage_policy
  topic_kms_key_name                = var.topic_kms_key_name
  grant_bigquery_project_roles      = var.grant_bigquery_project_roles
  grant_cloud_storage_project_roles = var.grant_cloud_storage_project_roles
  grant_token_creator               = var.grant_token_creator
  schema                            = var.schema
}
