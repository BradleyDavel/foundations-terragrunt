mock_provider "google" {
  override_during = plan
}
mock_provider "google-beta" {
  override_during = plan
}

run "native_options_and_naming" {
  command = plan
  module {
    source = "./tests/fixtures"
  }
  assert {
    condition     = !contains(keys(output.budget_naming_labels), "cost_center") && output.budget_naming_labels.namespace == "example"
    error_message = "Budget billing filters must stay separate from generated naming labels."
  }
  assert {
    condition     = output.context_bucket_name == "example-context-artifacts-euw2-dev-project123"
    error_message = "Callers must honour a component name supplied through naming_context."
  }
  assert {
    condition     = output.network_name == "example-apps-euw2-dev"
    error_message = "The network caller must expose its generated identifier."
  }
  assert {
    condition     = output.bucket_name == "example-artifacts-euw2-dev-project123" && output.bucket_labels.owner == "platform"
    error_message = "Globally scoped bucket names must include the tenant, with native labels retained."
  }
  assert {
    condition     = output.disabled_name == null
    error_message = "Disabled callers must return null for native outputs."
  }
  assert {
    condition     = output.firestore_name == "(default)"
    error_message = "The native Firestore database name must remain literal."
  }
  assert {
    condition     = output.environment_firestore_names.dev == "example-firestore-euw2-dev" && output.environment_firestore_names.prod == "example-firestore-euw2-prod"
    error_message = "Unnamed Firestore databases must get distinct names for each environment."
  }
  assert {
    condition     = output.logging_name == "_Default"
    error_message = "Reserved Logging bucket names must remain literal alongside native Fabric context."
  }
  assert {
    condition     = toset(output.network_tags) == toset(["allow-app"])
    error_message = "Compute network tags must remain separate from metadata labels."
  }
}
