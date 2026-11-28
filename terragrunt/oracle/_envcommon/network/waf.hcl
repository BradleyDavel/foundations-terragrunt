locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-waf"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  waf_configuration = {
    "waf" = {
      "example" = {
        "backend_type"     = "<backend-type>",
        "load_balancer_id" = "<load-balancer-id>",
        "compartment_id"   = local.compartment_vars.locals.oci_compartment_ocid
      }
    },
    "default_compartment_id" = local.compartment_vars.locals.oci_compartment_ocid
  }

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # compartments_dependency = null
  # naming_context = {}
}
