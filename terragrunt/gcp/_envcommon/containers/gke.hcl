locals {
  base_source_url = "${get_repo_root()}//terraform/modules/gcp/cft/terraform-gcp-cft-kubernetes-engine"
  project_vars    = read_terragrunt_config(find_in_parent_folders("project.hcl"))
  region_vars     = read_terragrunt_config(find_in_parent_folders("region.hcl"))
}

inputs = {
  region        = local.region_vars.locals.gcp_region
  project_id    = local.project_vars.locals.gcp_project_id
  network       = "<network-name-or-self-link>"
  subnetwork    = "<subnetwork-name>"
  ip_range_pods = "<pods-secondary-range-name>"
  name          = "kubernetes-engine"

  # Optional inputs retain module defaults; the deployment root supplies naming_context.
  # description = ""
  # regional = true
  # zones = []
  # network_project_id = ""
  # kubernetes_version = "latest"
  # master_authorized_networks = []
  # gcp_public_cidrs_access_enabled = null
  # enable_vertical_pod_autoscaling = false
  # horizontal_pod_autoscaling = true
  # http_load_balancing = true
  # service_external_ips = null
  # insecure_kubelet_readonly_port_enabled = null
  # datapath_provider = "DATAPATH_PROVIDER_UNSPECIFIED"
  # maintenance_start_time = "05:00"
  # maintenance_exclusions = []
  # maintenance_end_time = ""
  # maintenance_recurrence = ""
  # additional_ip_range_pods = []
  # additional_ip_ranges_config = []
  # ip_range_services = null
  # stack_type = "IPV4"
  # node_pools = [
  #     {
  #       name = "default-node-pool"
  #     },
  #   ]
  # windows_node_pools = []
  # node_pools_labels = {
  #     all               = {}
  #     default-node-pool = {}
  #   }
  # node_pools_resource_labels = {
  #     all               = {}
  #     default-node-pool = {}
  #   }
  # node_pools_resource_manager_tags = {
  #     all               = {}
  #     default-node-pool = {}
  #   }
  # node_pools_metadata = {
  #     all               = {}
  #     default-node-pool = {}
  #   }
  # node_pools_linux_node_configs_sysctls = {
  #     all               = {}
  #     default-node-pool = {}
  #   }
  # node_pools_cgroup_mode = {
  #     all               = ""
  #     default-node-pool = ""
  #   }
  # node_pools_transparent_hugepage_enabled = {
  #     all               = ""
  #     default-node-pool = ""
  #   }
  # node_pools_transparent_hugepage_defrag = {
  #     all               = ""
  #     default-node-pool = ""
  #   }
  # node_pools_hugepage_size_2m = {
  #     all               = ""
  #     default-node-pool = ""
  #   }
  # node_pools_hugepage_size_1g = {
  #     all               = ""
  #     default-node-pool = ""
  #   }
  # enable_cost_allocation = false
  # resource_usage_export_dataset_id = ""
  # enable_network_egress_export = false
  # enable_resource_consumption_export = true
  # cluster_autoscaling = {
  #     enabled                      = false
  #     autoscaling_profile          = "BALANCED"
  #     max_cpu_cores                = 0
  #     min_cpu_cores                = 0
  #     max_memory_gb                = 0
  #     min_memory_gb                = 0
  #     gpu_resources                = []
  #     auto_repair                  = true
  #     auto_upgrade                 = true
  #     disk_size                    = 100
  #     disk_type                    = "pd-standard"
  #     image_type                   = "COS_CONTAINERD"
  #     enable_secure_boot           = false
  #     enable_integrity_monitoring  = true
  #     enable_default_compute_class = false
  #   }
  # node_pools_taints = {
  #     all               = []
  #     default-node-pool = []
  #   }
  # node_pools_tags = {
  #     all               = []
  #     default-node-pool = []
  #   }
  # node_pools_oauth_scopes = {
  #     all               = ["https://www.googleapis.com/auth/cloud-platform"]
  #     default-node-pool = []
  #   }
  # network_tags = []
  # resource_manager_tags = {}
  # enable_k8s_beta_apis = []
  # stub_domains = {}
  # upstream_nameservers = []
  # non_masquerade_cidrs = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"]
  # ip_masq_resync_interval = "60s"
  # ip_masq_link_local = false
  # configure_ip_masq = false
  # logging_service = "logging.googleapis.com/kubernetes"
  # monitoring_service = "monitoring.googleapis.com/kubernetes"
  # create_service_account = true
  # grant_registry_access = false
  # registry_project_ids = []
  # service_account = ""
  # service_account_name = ""
  # boot_disk_kms_key = null
  # issue_client_certificate = false
  # cluster_ipv4_cidr = null
  # cluster_resource_labels = {}
  # deploy_using_private_endpoint = false
  # enable_private_endpoint = false
  # enable_private_nodes = true
  # master_ipv4_cidr_block = null
  # private_endpoint_subnetwork = null
  # master_global_access_enabled = true
  # dns_cache = false
  # authenticator_security_group = null
  # identity_namespace = "enabled"
  # enable_mesh_certificates = false
  # release_channel = "REGULAR"
  # gateway_api_channel = null
  # add_cluster_firewall_rules = false
  # add_master_webhook_firewall_rules = false
  # firewall_priority = 1000
  # firewall_inbound_ports = ["8443", "9443", "15017"]
  # add_shadow_firewall_rules = false
  # shadow_firewall_rules_priority = 999
  # shadow_firewall_rules_log_config = {
  #     metadata = "INCLUDE_ALL_METADATA"
  #   }
  # enable_confidential_nodes = false
  # hpa_profile = ""
  # enable_gcfs = false
  # enable_secret_manager_addon = false
  # enable_fqdn_network_policy = null
  # enable_cilium_clusterwide_network_policy = false
  # gke_auto_upgrade_config_patch_mode = null
  # in_transit_encryption_config = null
  # anonymous_authentication_config_mode = null
  # total_egress_bandwidth_tier = null
  # security_posture_mode = "DISABLED"
  # security_posture_vulnerability_mode = "VULNERABILITY_DISABLED"
  # disable_default_snat = false
  # enable_default_node_pools_metadata = true
  # notification_config_topic = ""
  # notification_filter_event_type = []
  # deletion_protection = true
  # enable_tpu = false
  # filestore_csi_driver = false
  # agent_sandbox_enabled = null
  # lustre_csi_driver = null
  # enable_legacy_lustre_port = false
  # network_policy = false
  # network_policy_provider = "CALICO"
  # initial_node_count = 0
  # remove_default_node_pool = false
  # disable_legacy_metadata_endpoints = true
  # default_max_pods_per_node = 110
  # database_encryption = [{
  #     state    = "DECRYPTED"
  #     key_name = ""
  #   }]
  # enable_shielded_nodes = true
  # enable_binary_authorization = false
  # node_metadata = "GKE_METADATA"
  # cluster_dns_provider = "PROVIDER_UNSPECIFIED"
  # cluster_dns_scope = "DNS_SCOPE_UNSPECIFIED"
  # cluster_dns_domain = ""
  # additive_vpc_scope_dns_domain = ""
  # gce_pd_csi_driver = true
  # gcs_fuse_csi_driver = false
  # gke_backup_agent_config = false
  # stateful_ha = false
  # parallelstore_csi_driver = null
  # ray_operator_config = {
  #     enabled            = false
  #     logging_enabled    = false
  #     monitoring_enabled = false
  #   }
  # timeouts = {}
  # monitoring_enabled_components = []
  # logging_enabled_components = []
  # monitoring_enable_managed_prometheus = null
  # monitoring_auto_monitoring_config_scope = "NONE"
  # monitoring_enable_observability_metrics = false
  # monitoring_enable_observability_relay = false
  # enable_kubernetes_alpha = false
  # config_connector = false
  # enable_intranode_visibility = false
  # enable_l4_ilb_subsetting = false
  # disable_l4_lb_firewall_reconciliation = null
  # enable_multi_networking = null
  # enable_identity_service = false
  # fleet_project = null
  # logging_variant = null
  # monitoring_metric_writer_role = "roles/monitoring.metricWriter"
  # enterprise_config = null
  # dns_allow_external_traffic = null
  # dns_enable_k8s_tokens_via_dns = null
  # ip_endpoints_enabled = null
  # rbac_binding_config = {
  #     enable_insecure_binding_system_unauthenticated = null
  #     enable_insecure_binding_system_authenticated   = null
  #   }
  # network_tier_config = null
  # user_managed_keys_config = null
  # naming_context = {}
}
