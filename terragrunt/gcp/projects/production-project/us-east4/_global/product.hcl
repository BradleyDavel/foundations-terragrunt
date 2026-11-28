# Regional platform namespace across products.
locals {
  product_name = "platform"
  labels = {
    management_team = "platform-team"
    created_by      = "terragrunt"
    cost_center     = "production-project"
  }
}
