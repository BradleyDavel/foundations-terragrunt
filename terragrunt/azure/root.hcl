locals {
  subscription_vars        = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars              = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  product_vars             = read_terragrunt_config(find_in_parent_folders("product.hcl"))
  environment_vars         = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
  shared_subscription_vars = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/subscriptions/shared-subscription/subscription.hcl")

  subscription_id        = local.subscription_vars.locals.azure_subscription_id
  tenant_id              = local.subscription_vars.locals.azure_tenant_id
  shared_subscription_id = local.shared_subscription_vars.locals.azure_subscription_id
  shared_tenant_id       = local.shared_subscription_vars.locals.azure_tenant_id

  context = {
    namespace        = local.product_vars.locals.product_name
    environment      = local.environment_vars.locals.environment
    attributes       = [local.region_vars.locals.azure_region_code]
    tenant           = local.subscription_id
    label_key_case   = "lower"
    label_value_case = "lower"
    label_order      = ["namespace", "name", "attributes", "environment"]
    tags             = local.product_vars.locals.tags
  }
}

generate "provider" {
  path      = "provider_override.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.11, < 2.0"
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.81"
    }
    azapi = {
      source = "Azure/azapi"
      version = "~> 2.12"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "${local.subscription_id}"
  tenant_id = "${local.tenant_id}"
  use_cli = true
  storage_use_azuread = true
}
provider "azapi" {
  subscription_id = "${local.subscription_id}"
  tenant_id = "${local.tenant_id}"
  use_cli = true
}
EOF
}

generate "shared_provider" {
  path      = "shared_provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "azurerm" {
  alias = "shared"
  features {}
  subscription_id = "${local.shared_subscription_id}"
  tenant_id = "${local.shared_tenant_id}"
  use_cli = true
  storage_use_azuread = true
}
provider "azapi" {
  alias = "shared"
  subscription_id = "${local.shared_subscription_id}"
  tenant_id = "${local.shared_tenant_id}"
  use_cli = true
}
EOF
}

remote_state {
  backend = "azurerm"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    subscription_id      = local.shared_subscription_id
    tenant_id            = local.shared_tenant_id
    resource_group_name  = local.shared_subscription_vars.locals.state_resource_group_name
    storage_account_name = local.shared_subscription_vars.locals.state_storage_account_name
    container_name       = local.shared_subscription_vars.locals.state_container_name
    key                  = "azure/${path_relative_to_include()}/terraform.tfstate"
    use_azuread_auth     = true
    use_cli              = true
  }
}

inputs = {
  context = local.context
}
