mock_provider "oci" {
  override_during = plan
  mock_data "oci_objectstorage_namespace" {
    defaults = { namespace = "examplenamespace" }
  }
}

variables {
  tenancy_ocid = "ocid1.tenancy.oc1..example"
}

run "single_region_bucket" {
  command = plan
  variables {
    service_connectors_configuration = {
      default_compartment_id = "ocid1.compartment.oc1..example"
      buckets = {
        logs = { name = "example-logs" }
      }
    }
  }
  assert {
    condition     = output.service_connector_buckets["logs"].name == "example-logs"
    error_message = "Ordinary buckets must work with only the standard OCI provider."
  }
}

run "reject_cross_region_bucket_creation" {
  command = plan
  variables {
    naming_context = { enabled = false }
    service_connectors_configuration = {
      default_compartment_id = "ocid1.compartment.oc1..example"
      buckets = {
        logs = { name = "example-logs", replica_region = "us-ashburn-1" }
      }
    }
  }
  expect_failures = [var.service_connectors_configuration]
}
