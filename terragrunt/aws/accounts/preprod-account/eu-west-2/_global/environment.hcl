# Shared across products in this account and region, independent of their environments.
# Central DNS, TGWs, VPNs and ECR remain owned by the shared account.
# See ownership.md at the repository root for resource placement rules.
locals {
  environment = "shared"
}
