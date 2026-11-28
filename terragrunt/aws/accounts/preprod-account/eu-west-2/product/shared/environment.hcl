# Shared across this product's environments in this account and region.
# Consume central DNS, TGWs, VPNs and ECR from the shared account; do not duplicate them.
# See ownership.md at the repository root for resource placement rules.
locals {
  environment = "shared"
}
