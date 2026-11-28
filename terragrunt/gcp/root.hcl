locals {
  project_vars        = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars         = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  product_vars        = read_terragrunt_config(find_in_parent_folders("product.hcl"))
  environment_vars    = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
  shared_project_vars = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/projects/shared-project/project.hcl")

  project_id             = local.project_vars.locals.gcp_project_id
  region                 = local.region_vars.locals.gcp_region
  zone                   = local.region_vars.locals.availability_zones[0]
  service_account        = local.project_vars.locals.gcp_service_account
  shared_project_id      = local.shared_project_vars.locals.gcp_project_id
  shared_service_account = local.shared_project_vars.locals.gcp_service_account

  naming_context = {
    namespace        = local.product_vars.locals.product_name
    environment      = local.environment_vars.locals.environment
    attributes       = [local.region_vars.locals.gcp_region_code]
    tenant           = local.project_id
    label_key_case   = "lower"
    label_value_case = "lower"
    label_order      = ["namespace", "name", "attributes", "environment"]
    tags             = local.product_vars.locals.labels
  }
}

generate "provider" {
  path      = "provider_override.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.12.2, < 2.0"
  required_providers {
    google = {
      source = "hashicorp/google"
      version = ">= 7.40, < 8.0"
    }
    google-beta = {
      source = "hashicorp/google-beta"
      version = ">= 7.40, < 8.0"
    }
  }
}
provider "google" {
  project = ${jsonencode(local.project_id)}
  region = ${jsonencode(local.region)}
  zone = ${jsonencode(local.zone)}
  impersonate_service_account = ${jsonencode(local.service_account)}
}
provider "google-beta" {
  project = ${jsonencode(local.project_id)}
  region = ${jsonencode(local.region)}
  zone = ${jsonencode(local.zone)}
  impersonate_service_account = ${jsonencode(local.service_account)}
}
EOF
}

generate "shared_provider" {
  path      = "shared_provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "google" {
  alias = "shared"
  project = ${jsonencode(local.shared_project_id)}
  region = ${jsonencode(local.region)}
  zone = ${jsonencode(local.zone)}
  impersonate_service_account = ${jsonencode(local.shared_service_account)}
}
provider "google-beta" {
  alias = "shared"
  project = ${jsonencode(local.shared_project_id)}
  region = ${jsonencode(local.region)}
  zone = ${jsonencode(local.zone)}
  impersonate_service_account = ${jsonencode(local.shared_service_account)}
}
EOF
}

remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = merge({
    bucket               = local.shared_project_vars.locals.state_bucket_name
    prefix               = "gcp/${path_relative_to_include()}"
    skip_bucket_creation = true
    }, local.shared_service_account == null ? {} : {
    impersonate_service_account = local.shared_service_account
  })
}

inputs = {
  naming_context = local.naming_context
}
