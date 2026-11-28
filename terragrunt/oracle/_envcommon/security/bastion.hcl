locals {
  base_source_url = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-bastion"
}

inputs = {

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # bastions_configuration = null
  # sessions_configuration = null
  # enable_output = true
  # module_name = "bastion"
  # compartments_dependency = null
  # network_dependency = null
  # instances_dependency = null
  # endpoints_dependency = null
  # naming_context = {}
}
