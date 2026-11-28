locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-cloud-run"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  project_id   = local.project_vars.locals.gcp_project_id
  location     = local.region_vars.locals.gcp_region
  containers   = [{ container_image = "<container-image>" }]
  service_name = "cloud-run"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # description = null
  # node_selector = null
  # gpu_zonal_redundancy_disabled = false
  # create_service_account = true
  # service_account_project_roles = []
  # ingress = "INGRESS_TRAFFIC_ALL"
  # members = []
  # iap_members = []
  # vpc_access = null
  # cloud_run_deletion_protection = true
  # enable_prometheus_sidecar = false
  # volumes = []
  # traffic = []
  # service_scaling = null
  # service_labels = {}
  # service_annotations = {}
  # client = {}
  # launch_stage = "GA"
  # custom_audiences = null
  # binary_authorization = null
  # revision = null
  # template_scaling = null
  # template_labels = {}
  # template_annotations = {}
  # timeout = null
  # service_account = null
  # encryption_key = null
  # max_instance_request_concurrency = null
  # session_affinity = null
  # execution_environment = "EXECUTION_ENVIRONMENT_GEN2"
  # verified_domain_name = []
  # certificate_mode = "NONE"
  # force_override = false
  # domain_map_labels = {}
  # domain_map_annotations = {}
  # naming_context = {}
}
