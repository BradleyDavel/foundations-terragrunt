# Platform namespace and tags for resources shared across products in this region.
locals {
  product_name = "platform"
  tags = {
    ManagementTeam = "platform-team"
    BusinessUnit   = "development"
    CreatedBy      = "terragrunt"
    CostCenter     = "production-account"
  }
}
