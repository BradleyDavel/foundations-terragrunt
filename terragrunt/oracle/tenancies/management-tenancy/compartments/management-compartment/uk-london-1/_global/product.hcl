# Regional platform namespace across products.
locals {
  product_name  = "platform"
  freeform_tags = { management_team = "platform-team", created_by = "terragrunt", cost_center = "management-tenancy" }
}
