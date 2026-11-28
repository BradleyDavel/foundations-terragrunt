mock_provider "azapi" {}

variables {
  parent_id        = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/network"
  location         = "eastus"
  peering_location = "us-east-1"
  context          = { namespace = "example", environment = "shared", attributes = ["eus"] }
}

run "initiate_from_azure" {
  command = plan
  variables { partner_account_id = "123456789012" }
  assert {
    condition     = azapi_resource.this[0].body.sku.tier == "MultiCloud" && azapi_resource.this[0].body.properties.partnerAccountId == "123456789012"
    error_message = "Azure must use the managed MultiCloud SKU and remote account contract."
  }
  assert {
    condition     = !contains(keys(azapi_resource.this[0].body.properties), "activationKey") && azapi_resource.this[0].body.properties.serviceProviderProperties.bandwidthInMbps == 1000
    error_message = "Initiation must omit the input activation key and retain the preview capacity."
  }
}

run "accept_peer_request" {
  command = plan
  variables { activation_key = "example-activation-key" }
  assert {
    condition     = azapi_resource.this[0].body.properties.activationKey == "example-activation-key" && !contains(keys(azapi_resource.this[0].body.properties), "partnerAccountId")
    error_message = "Peer acceptance must use activationKey without partnerAccountId."
  }
}

run "reject_mixed_request_modes" {
  command = plan
  variables {
    partner_account_id = "123456789012"
    activation_key     = "example-activation-key"
  }
  expect_failures = [azapi_resource.this]
}

run "disabled" {
  command = plan
  variables { context = { enabled = false } }
  assert {
    condition     = length(azapi_resource.this) == 0 && output.id == null
    error_message = "Disabled context must not create a Multicloud Interconnect resource."
  }
}
