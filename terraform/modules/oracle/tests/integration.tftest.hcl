mock_provider "oci" {
  override_during = plan
}

run "naming_and_native_interfaces" {
  command = plan
  module { source = "./tests/fixtures" }
  assert {
    condition     = output.vcn.display_name == "example-apps-lhr-dev" && output.vcn.cidr_blocks == tolist(["10.20.0.0/16"])
    error_message = "The upstream VCN must use generated names and retain native addressing inputs."
  }
  assert {
    condition     = output.bucket_name == "example-artifacts-lhr-dev-team01" && output.bucket_namespace == "literalstoragenamespace"
    error_message = "Bucket naming must use context while the OCI storage namespace stays literal."
  }
  assert {
    condition     = output.bucket_freeform_tags.Owner == "Platform" && output.bucket_defined_tags["Finance.CostCenter"] == "Example"
    error_message = "Free-form and governed defined tags must remain separate and preserve native values."
  }
  assert {
    condition     = output.zone_name == "internal.example.com"
    error_message = "DNS zone names must stay literal."
  }
  assert {
    condition     = output.repository_path == "team/api"
    error_message = "Explicit container repository paths must stay literal."
  }
  assert {
    condition     = output.budgets.apps.display_name == "Literal Budget Name" && output.budgets.apps.freeform_tags.Owner == "Platform" && output.budgets.apps.freeform_tags.namespace == "example"
    error_message = "Collection modules must keep explicit names and native keys while inheriting default naming tags."
  }
  assert {
    condition     = output.disabled_id == null
    error_message = "Disabled callers must return null resource IDs."
  }
}
