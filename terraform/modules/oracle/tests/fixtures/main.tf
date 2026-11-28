terraform {
  required_version = ">= 1.7, < 2.0"
  required_providers {
    oci = { source = "oracle/oci", version = ">= 9.13, < 10.0" }
  }
}

locals {
  context = {
    namespace   = "example"
    environment = "dev"
    attributes  = ["lhr"]
    tenant      = "team01"
  }
  compartment_id = "ocid1.compartment.oc1..aaaaaaaaexamplecompartment"
  tenancy_id     = "ocid1.tenancy.oc1..aaaaaaaaexampletenancy"
}

module "vcn" {
  source         = "../../oci/terraform-oracle-oci-vcn"
  compartment_id = local.compartment_id
  tenancy_id     = local.tenancy_id
  vcn_name       = "apps"
  vcn_cidrs      = ["10.20.0.0/16"]
  naming_context = local.context
}

module "bucket" {
  source         = "../../custom/terraform-oracle-object-storage-bucket"
  compartment_id = local.compartment_id
  namespace      = "literalstoragenamespace"
  name           = "artifacts"
  access_type    = "NoPublicAccess"
  versioning     = "Enabled"
  freeform_tags  = { Owner = "Platform" }
  defined_tags   = { "Finance.CostCenter" = "Example" }
  naming_context = local.context
}

module "zone" {
  source         = "../../custom/terraform-oracle-dns-zone"
  compartment_id = local.compartment_id
  name           = "internal.example.com"
  zone_type      = "PRIMARY"
  scope          = "PRIVATE"
  naming_context = local.context
}

module "container_repository" {
  source         = "../../custom/terraform-oracle-container-repository"
  compartment_id = local.compartment_id
  display_name   = "team/api"
  is_public      = false
  naming_context = local.context
}

module "budgets" {
  source       = "../../oci/terraform-oracle-oci-budgets"
  tenancy_ocid = local.tenancy_id
  budgets_configuration = {
    default_freeform_tags = { Owner = "Platform" }
    budgets = {
      apps = { name = "Literal Budget Name", amount = 100 }
    }
  }
  naming_context = local.context
}

module "disabled_bucket" {
  source         = "../../custom/terraform-oracle-object-storage-bucket"
  compartment_id = local.compartment_id
  namespace      = "literalstoragenamespace"
  naming_context = { enabled = false }
}

output "vcn" { value = module.vcn.vcn_all_attributes }
output "bucket_name" { value = module.bucket.name }
output "bucket_namespace" { value = module.bucket.namespace }
output "bucket_freeform_tags" { value = module.bucket.freeform_tags }
output "bucket_defined_tags" { value = module.bucket.defined_tags }
output "zone_name" { value = module.zone.name }
output "repository_path" { value = module.container_repository.display_name }
output "budgets" { value = module.budgets.budgets }
output "disabled_id" { value = module.disabled_bucket.id }
