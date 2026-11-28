locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/custom/terraform-oracle-container-instance"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  compartment_id      = local.compartment_vars.locals.oci_compartment_ocid
  availability_domain = local.region_vars.locals.availability_domains["1"]
  display_name        = "application"
  shape               = "CI.Standard.E4.Flex"
  shape_config = {
    ocpus         = 1
    memory_in_gbs = 2
  }
  containers = [{
    display_name = "application"
    image_url    = "<container-image>"
  }]
  vnics = [{
    subnet_id             = "<private-subnet-ocid>"
    is_public_ip_assigned = false
    nsg_ids               = ["<container-nsg-ocid>"]
  }]

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # container_restart_policy = null
  # defined_tags = {}
  # fault_domain = null
  # freeform_tags = {}
  # graceful_shutdown_timeout_in_seconds = null
  # state = null
  # dns_config = null
  # image_pull_secrets = []
  # security_context = null
  # timeouts = null
  # volumes = []
  # naming_context = {}
}
