terraform {
  required_version = ">= 1.12.2"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 7.40, < 8"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = ">= 7.40, < 8"
    }
  }
}

locals {
  context = {
    namespace   = "example"
    environment = "dev"
    attributes  = ["euw2"]
    tenant      = "project123"
  }
}

module "budget" {
  source          = "../../cft/terraform-gcp-cft-budget"
  billing_account = "000000-000000-000000"
  projects        = ["example-platform-dev"]
  amount          = 100
  labels          = { cost_center = "platform" }
  naming_context  = local.context
}

output "budget_naming_labels" {
  value = module.budget.label_tags
}

module "network" {
  source         = "../../cft/terraform-gcp-cft-network"
  project_id     = "example-platform-dev"
  network_name   = "apps"
  subnets        = []
  naming_context = local.context
}

module "bucket" {
  source                   = "../../cft/terraform-gcp-cft-storage-bucket"
  project_id               = "example-platform-dev"
  location                 = "EU"
  name                     = "artifacts"
  naming_context           = local.context
  labels                   = { owner = "platform" }
  force_destroy            = false
  public_access_prevention = "enforced"
}

module "disabled_bucket" {
  source         = "../../cft/terraform-gcp-cft-storage-bucket"
  project_id     = "example-platform-dev"
  location       = "EU"
  naming_context = { enabled = false }
}

module "firestore" {
  source     = "../../fabric/terraform-gcp-fabric-firestore"
  project_id = "example-platform-dev"
  database = {
    name                    = "(default)"
    location_id             = "eur3"
    type                    = "FIRESTORE_NATIVE"
    delete_protection_state = "DELETE_PROTECTION_ENABLED"
  }
  naming_context = local.context
}

module "environment_firestore" {
  for_each   = toset(["dev", "prod"])
  source     = "../../fabric/terraform-gcp-fabric-firestore"
  project_id = "example-platform-dev"
  database = {
    name                    = null
    location_id             = "europe-west2"
    type                    = "FIRESTORE_NATIVE"
    delete_protection_state = "DELETE_PROTECTION_ENABLED"
  }
  naming_context = merge(local.context, { environment = each.key })
}

module "logging_bucket" {
  source         = "../../fabric/terraform-gcp-fabric-logging-bucket"
  parent         = "example-platform-dev"
  name           = "_Default"
  naming_context = local.context
  context        = { project_ids = {} }
}

module "instance_template" {
  source                 = "../../cft/terraform-gcp-cft-instance-template"
  project_id             = "example-platform-dev"
  region                 = "europe-west2"
  name_prefix            = "workers"
  machine_type           = "e2-small"
  network                = "projects/example-platform-dev/global/networks/apps"
  create_service_account = false
  service_account        = { email = "worker@example-platform-dev.iam.gserviceaccount.com", scopes = [] }
  tags                   = ["allow-app"]
  labels                 = { owner = "platform" }
  naming_context         = local.context
}

output "network_name" {
  value = module.network.label_id
}
output "bucket_name" {
  value = module.bucket.name
}
output "bucket_labels" {
  value = module.bucket.label_tags
}
output "disabled_name" {
  value = module.disabled_bucket.name
}
output "firestore_name" {
  value = module.firestore.firestore_database.name
}
output "environment_firestore_names" {
  value = { for environment, database in module.environment_firestore : environment => database.firestore_database.name }
}
output "logging_name" {
  value = module.logging_bucket.label_id
}
output "network_tags" {
  value = module.instance_template.tags
}

module "bucket_from_context" {
  source         = "../../cft/terraform-gcp-cft-storage-bucket"
  project_id     = "example-platform-dev"
  location       = "EU"
  naming_context = merge(local.context, { name = "context-artifacts" })
}
output "context_bucket_name" {
  value = module.bucket_from_context.label_id
}
