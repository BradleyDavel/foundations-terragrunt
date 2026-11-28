locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-certificate"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
}

inputs = {
  compartment_id = local.compartment_vars.locals.oci_compartment_ocid
  certificate_config = [{
    "config_type"                     = "ISSUED_BY_INTERNAL_CA",
    "issuer_certificate_authority_id" = "<certificate-authority-ocid>",
    "key_algorithm"                   = "RSA2048",
    "subject" = [{
      "common_name" = "<certificate-common-name>"
    }]
  }]

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # current_version_number = null
  # defined_tags = {}
  # description = null
  # freeform_tags = {}
  # name = null
  # certificate_rules = []
  # timeouts = null
  # naming_context = {}
}
