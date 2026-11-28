mock_provider "google" {
  override_during = plan
}

run "shared_center_and_isolated_edges" {
  command = plan
  variables {
    project_id              = "example-network"
    ncc_hub_name            = "hub"
    ncc_hub_preset_topology = "STAR"
    ncc_groups              = { center = { name = "center" }, edge = { name = "edge" } }
    vpc_spokes = {
      shared     = { uri = "projects/example-shared/global/networks/shared", group = "center" }
      preprod    = { uri = "projects/example-preprod/global/networks/preprod", group = "edge" }
      production = { uri = "projects/example-production/global/networks/production", group = "edge" }
    }
  }
  assert {
    condition     = output.ncc_hub.preset_topology == "STAR"
    error_message = "The hub must use STAR rather than the default mesh."
  }
  assert {
    condition     = endswith(output.vpc_spokes.shared.group, "/groups/center") && alltrue([for key in ["preprod", "production"] : endswith(output.vpc_spokes[key].group, "/groups/edge")])
    error_message = "Shared belongs in center; workloads must remain isolated edge spokes."
  }
}
