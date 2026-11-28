locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-cloud-dns"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  domain     = "<private-domain>."
  project_id = local.project_vars.locals.gcp_project_id
  name       = "cloud-dns"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # private_visibility_config_networks = []
  # gke_clusters_list = []
  # target_name_server_addresses = []
  # target_network = ""
  # description = "Managed by Terraform"
  # type = "private"
  # dnssec_config = {}
  # labels = {}
  # default_key_specs_key = {}
  # default_key_specs_zone = {}
  # force_destroy = false
  # service_namespace_url = ""
  # recordsets = []
  # enable_logging = false
  # iam_choice = null
  # member = null
  # members = null
  # role = null
  # naming_context = {}
}
