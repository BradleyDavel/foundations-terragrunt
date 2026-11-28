# Product namespace shared by its environments.
locals {
  product_name = "product"
  labels = {
    management_team = "platform-team"
    created_by      = "terragrunt"
    cost_center     = "production-project"
  }
}
