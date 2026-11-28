locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-oke-workers"
  tenancy_vars     = read_terragrunt_config(find_in_parent_folders("tenancy.hcl"))
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
}

inputs = {
  apiserver_private_host = "<apiserver-private-host>"
  assign_dns             = true
  assign_public_ip       = false
  pod_subnet_id          = "<pod-subnet-id>"
  worker_subnet_id       = "<worker-subnet-id>"
  ad_numbers_to_names    = local.region_vars.locals.availability_domains
  ad_numbers             = local.region_vars.locals.availability_domain_numbers
  timezone               = "UTC"
  agent_config = {
    "are_all_plugins_disabled" = false,
    "is_management_disabled"   = false,
    "is_monitoring_disabled"   = false,
    "plugins_config"           = {}
  }
  compartment_id     = local.compartment_vars.locals.oci_compartment_ocid
  tenancy_id         = local.tenancy_vars.locals.oci_tenancy_ocid
  cluster_id         = "<oke-cluster-ocid>"
  kubernetes_version = "<kubernetes-version>"
  state_id           = "${local.product_vars.locals.product_name}-${local.region_vars.locals.oci_region_code}-${local.environment_vars.locals.environment}"

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # freeform_tags = {}
  # defined_tags = {}
  # use_defined_tags = false
  # tag_namespace = "oke"
  # cluster_type = "basic"
  # cluster_ca_cert = null
  # cluster_dns = null
  # cni_type = "flannel"
  # oke_ip_families = ["IPv4"]
  # subnet_ids = {}
  # nsg_ids = {}
  # worker_pools = {}
  # worker_pool_mode = "node-pool"
  # worker_pool_size = 0
  # gmc_scale_is_upsize_enabled = true
  # gmc_scale_is_downsize_enabled = true
  # gmc_scale_target_size = 18
  # image_ids = {}
  # indexed_images = {}
  # ssh_public_key = null
  # worker_nsg_ids = []
  # pod_nsg_ids = []
  # kubeproxy_mode = "iptables"
  # block_volume_type = "paravirtualized"
  # node_labels = {}
  # node_metadata = {}
  # image_id = null
  # image_type = "oke"
  # image_os = "Oracle Linux"
  # image_os_version = "8"
  # shape = {
  #     shape            = "VM.Standard.E4.Flex",
  #     ocpus            = 2,
  #     memory           = 16,
  #     boot_volume_size = 50
  #   }
  # capacity_reservation_id = null
  # preemptible_config = {
  #     enable                  = false,
  #     is_preserve_boot_volume = false
  #   }
  # cloud_init = []
  # disable_default_cloud_init = false
  # volume_kms_key_id = null
  # pv_transit_encryption = false
  # max_pods_per_node = 31
  # legacy_imds_endpoints_disabled = false
  # allow_short_container_image_names = false
  # platform_config = null
  # compute_clusters = {}
  # naming_context = {}
}
