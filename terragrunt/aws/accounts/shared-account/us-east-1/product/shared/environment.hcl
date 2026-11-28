# Central services owned by the shared account, serving products and workload accounts.
# Public hosted zones belong in regional _global; workloads stay in their own accounts.
# See ownership.md at the repository root for resource placement rules.
locals {
  environment = "shared"
}
