locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-load-balancer"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  l7_load_balancers_configuration = {
    "l7_load_balancers" = {
      "example" = {
        "display_name"                   = "<display-name>",
        "shape"                          = "<shape>",
        "subnet_ids"                     = ["<subnet-ocid>"],
        "subnet_keys"                    = null,
        "network_configuration_category" = null,
        "compartment_id"                 = local.compartment_vars.locals.oci_compartment_ocid,
        "is_private"                     = true
      }
    }
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # module_name = "networking-l7-load-balancers"
  # compartments_dependency = null
  # network_dependency = null
  # naming_context = {}
}
