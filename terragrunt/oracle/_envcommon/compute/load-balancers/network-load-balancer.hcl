locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-network-load-balancer"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  nlb_configuration = {
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # enable_output = true
  # module_name = "network-load-balancer"
  # compartments_dependency = null
  # network_dependency = null
  # instances_dependency = null
  # private_ips_dependency = null
  # naming_context = {}
}
