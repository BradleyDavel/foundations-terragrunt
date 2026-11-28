locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-compute-instance"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  region            = local.region_vars.locals.gcp_region
  project_id        = local.project_vars.locals.gcp_project_id
  instance_template = "<instance-template-self-link>"
  hostname          = "compute-instance"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # network = ""
  # subnetwork = ""
  # subnetwork_project = ""
  # add_hostname_suffix = true
  # static_ips = []
  # access_config = []
  # ipv6_access_config = []
  # num_instances = 1
  # zone = null
  # hostname_suffix_separator = "-"
  # deletion_protection = false
  # alias_ip_ranges = []
  # resource_policies = []
  # labels = null
  # resource_manager_tags = null
  # naming_context = {}
}
