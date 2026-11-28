# Product namespace shared by its environments.
locals {
  product_name  = "product"
  freeform_tags = { management_team = "platform-team", created_by = "terragrunt", cost_center = "management-tenancy" }
}
