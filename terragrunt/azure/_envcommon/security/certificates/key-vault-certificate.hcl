locals {
  base_source_url   = "${get_repo_root()}//terraform/modules/azure/custom/terraform-azure-key-vault-certificate"
  subscription_vars = read_terragrunt_config(find_in_parent_folders("subscription.hcl"))
  region_vars       = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  key_vault_id = "<key-vault-resource-id>"
  issuer_name  = "<certificate-issuer>"
  subject      = "CN=<certificate-domain>"
  dns_names    = ["<certificate-domain>"]
  name         = "certificate"

  # Optional inputs retain their module defaults; context is inherited from root.hcl.
  # validity_in_months = 12
  # tags = {}
  # context = {}
}
