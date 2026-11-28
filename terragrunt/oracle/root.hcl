terraform_binary = "terraform"

locals {
  tenancy_vars        = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars    = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
  region_vars         = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  product_vars        = read_terragrunt_config(find_in_parent_folders("product.hcl"))
  environment_vars    = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
  shared_tenancy_vars = read_terragrunt_config("${dirname(find_in_parent_folders("root.hcl"))}/tenancies/shared-tenancy/tenancy.hcl")

  naming_context = {
    namespace        = local.product_vars.locals.product_name
    environment      = local.environment_vars.locals.environment
    attributes       = [local.region_vars.locals.oci_region_code]
    tenant           = local.compartment_vars.locals.oci_compartment_name
    label_key_case   = "lower"
    label_value_case = "lower"
    label_order      = ["namespace", "name", "attributes", "environment"]
    tags             = local.product_vars.locals.freeform_tags
  }
}

generate "provider" {
  path      = "provider_override.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.12.2, < 2.0"
  required_providers {
    oci = {
      source = "oracle/oci"
      version = ">= 9.13, < 10.0"
    }
  }
}
provider "oci" {
  tenancy_ocid = ${jsonencode(local.tenancy_vars.locals.oci_tenancy_ocid)}
  region = ${jsonencode(local.region_vars.locals.oci_region)}
  auth = ${jsonencode(local.tenancy_vars.locals.oci_auth)}
  config_file_profile = ${jsonencode(local.tenancy_vars.locals.oci_profile)}
}
EOF
}

generate "shared_provider" {
  path      = "shared_provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "oci" {
  alias = "shared"
  tenancy_ocid = ${jsonencode(local.shared_tenancy_vars.locals.oci_tenancy_ocid)}
  region = ${jsonencode(local.region_vars.locals.oci_region)}
  auth = ${jsonencode(local.shared_tenancy_vars.locals.oci_auth)}
  config_file_profile = ${jsonencode(local.shared_tenancy_vars.locals.oci_profile)}
}
EOF
}

remote_state {
  backend = "oci"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    bucket              = local.shared_tenancy_vars.locals.state_bucket_name
    namespace           = local.shared_tenancy_vars.locals.oci_object_storage_namespace
    region              = local.shared_tenancy_vars.locals.state_region
    tenancy_ocid        = local.shared_tenancy_vars.locals.oci_tenancy_ocid
    auth                = local.shared_tenancy_vars.locals.oci_auth
    config_file_profile = local.shared_tenancy_vars.locals.oci_profile
    key                 = "oracle/${path_relative_to_include()}/terraform.tfstate"
  }
}

inputs = {
  naming_context = local.naming_context
}
