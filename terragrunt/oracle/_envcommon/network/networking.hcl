locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-networking"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

# Choose this composite or the standalone VCN/subnet/DRG units for each resource; keep one owner.
inputs = {
  network_configuration = {
    "default_compartment_id"           = local.compartment_vars.locals.oci_compartment_ocid,
    "network_configuration_categories" = {}
  }
  tenancy_ocid = local.tenancy_vars.locals.oci_tenancy_ocid

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # module_name = "networking"
  # compartments_dependency = null
  # network_dependency = null
  # private_ips_dependency = null
  # naming_context = {}
}
