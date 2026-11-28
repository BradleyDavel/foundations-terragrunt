# Product namespace shared by its environments.
locals {
  product_name = "product"
  tags = {
    ManagementTeam = "platform-team"
    CreatedBy      = "terragrunt"
    CostCenter     = "management-subscription"
  }
}
