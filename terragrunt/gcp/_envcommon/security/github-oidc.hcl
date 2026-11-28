locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-github-oidc"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id          = local.project_vars.locals.gcp_project_id
  provider_id         = "github"
  attribute_condition = "assertion.repository == '<github-organization>/<github-repository>'"
  pool_id             = "github-oidc"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # pool_display_name = null
  # pool_description = "Workload Identity Pool managed by Terraform"
  # issuer_uri = "https://token.actions.githubusercontent.com"
  # provider_display_name = null
  # provider_description = "Workload Identity Pool Provider managed by Terraform"
  # attribute_mapping = {
  #     "google.subject"       = "assertion.sub"
  #     "attribute.actor"      = "assertion.actor"
  #     "attribute.aud"        = "assertion.aud"
  #     "attribute.repository" = "assertion.repository"
  #   }
  # allowed_audiences = []
  # sa_mapping = {}
  # naming_context = {}
}
