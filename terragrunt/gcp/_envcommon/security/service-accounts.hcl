locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-service-accounts"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id = local.project_vars.locals.gcp_project_id
  prefix     = "service-accounts"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # names = []
  # project_roles = []
  # grant_billing_role = false
  # billing_account_id = ""
  # grant_xpn_roles = true
  # org_id = ""
  # generate_keys = false
  # display_name = "Terraform-managed service account"
  # description = ""
  # descriptions = []
  # disabled = {}
  # naming_context = {}
}
