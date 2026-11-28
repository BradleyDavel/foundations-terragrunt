# Regional platform namespace across products.
locals {
  product_name = "platform"
  tags = {
    ManagementTeam = "platform-team"
    CreatedBy      = "terragrunt"
    CostCenter     = "management-subscription"
  }
}
