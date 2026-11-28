mock_provider "google-beta" {}

variables {
  project_id        = "example-shared-project"
  region            = "us-east4"
  remote_profile    = "https://networkconnectivity.googleapis.com/v1/projects/example-shared-project/locations/us-east4/remoteTransportProfiles/aws-us-east-1"
  remote_account_id = "123456789012"
  bandwidth         = "BPS_1G"
  advertised_routes = ["10.20.0.0/16"]
  naming_context    = { namespace = "example", environment = "shared", attributes = ["use4"] }
}

run "vpc_peering_transport" {
  command = plan
  variables { network = "https://www.googleapis.com/compute/v1/projects/example-shared-project/global/networks/shared" }
  assert {
    condition     = google_network_connectivity_transport.this[0].name == "example-cross-cloud-interconnect-use4-shared" && google_network_connectivity_transport.this[0].remote_account_id == "123456789012"
    error_message = "The transport must use the shared naming context and remote account."
  }
  assert {
    condition     = google_network_connectivity_transport.this[0].advertised_routes == tolist(["10.20.0.0/16"]) && google_network_connectivity_transport.this[0].hub == null
    error_message = "VPC peering must advertise only explicit routes and omit NCC hub settings."
  }
}

run "ncc_transport" {
  command = plan
  variables {
    hub                 = "projects/example-shared-project/locations/global/hubs/shared"
    psc_routing_enabled = true
  }
  assert {
    condition     = google_network_connectivity_transport.this[0].hub == "projects/example-shared-project/locations/global/hubs/shared" && google_network_connectivity_transport.this[0].network == null
    error_message = "NCC mode must attach the existing hub without a VPC peering target."
  }
}

run "reject_conflicting_network_targets" {
  command = plan
  variables {
    network = "https://www.googleapis.com/compute/v1/projects/example-shared-project/global/networks/shared"
    hub     = "projects/example-shared-project/locations/global/hubs/shared"
  }
  expect_failures = [google_network_connectivity_transport.this]
}

run "disabled" {
  command = plan
  variables { naming_context = { enabled = false } }
  assert {
    condition     = length(google_network_connectivity_transport.this) == 0 && output.id == null
    error_message = "Disabled context must not create a transport."
  }
}
