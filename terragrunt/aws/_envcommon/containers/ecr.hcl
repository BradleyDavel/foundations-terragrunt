locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ecr"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
}

inputs = {
  name                 = ""
  image_tag_mutability = "MUTABLE"
  use_fullname         = true
  force_delete         = true
  image_names          = ["default/hello-world"]

  # Repository options
  # scan_images_on_push = true
  # create_repositories = true
  # image_tag_mutability_exclusion_filter = []

  # Repository access
  # principals_full_access = []
  # principals_push_access = []
  # principals_readonly_access = []
  # principals_pull_though_access = []
  # principals_lambda = []
  # organizations_readonly_access = []
  # organizations_full_access = []
  # organizations_push_access = []
  # prefixes_pull_through_repositories = []

  # Lifecycle policies
  # max_image_count = 500
  # time_based_rotation = false
  # enable_lifecycle_policy = true
  # protected_tags = []
  # protected_tags_keep_count = 999999
  # custom_lifecycle_rules = []
  # default_lifecycle_rules_settings = {
  #   untagged_image_rule = {
  #     enabled = true
  #   }
  #   remove_old_image_rule = {
  #     enabled = true
  #   }
  # }

  # Encryption and replication
  # encryption_configuration = null
  # replication_configurations = []

  # Pull-through cache registries
  # pull_through_cache_docker_hub_enabled = false
  # pull_through_cache_docker_hub_prefix = "docker-hub"
  # pull_through_cache_docker_hub_credential_arn = null
  # pull_through_cache_ecr_public_enabled = false
  # pull_through_cache_ecr_public_prefix = "ecr-public"
  # pull_through_cache_quay_enabled = false
  # pull_through_cache_quay_prefix = "quay"
  # pull_through_cache_ghcr_enabled = false
  # pull_through_cache_ghcr_prefix = "ghcr"
  # pull_through_cache_ghcr_credential_arn = null

  # Pull-through cache policies, templates and scanning
  # pull_through_cache_enable_scanning = false
  # pull_through_cache_registry_policy_enabled = false
  # pull_through_cache_registry_policy_organization_ids = []
  # pull_through_cache_registry_policy_principal_arns = []
  # pull_through_cache_repository_creation_templates_enabled = false
  # pull_through_cache_repository_creation_template_applied_for = ["PULL_THROUGH_CACHE"]
  # pull_through_cache_repository_creation_template_image_tag_mutability = "MUTABLE"
  # pull_through_cache_repository_creation_template_lifecycle_policy_enabled = false
  # pull_through_cache_scan_type = "ENHANCED"
  # pull_through_cache_scanning_rules = []

}
