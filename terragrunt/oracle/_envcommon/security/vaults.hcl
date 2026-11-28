# IAM-enabled configurations run in the tenancy home region; other regions use existing IAM permissions.
locals {
  base_source_url = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-vaults"
}

inputs = {

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # vaults_configuration = null
  # compartments_dependency = null
  # vaults_dependency = null
  # enable_output = true
  # module_name = "vaults"
  # naming_context = {}
}
