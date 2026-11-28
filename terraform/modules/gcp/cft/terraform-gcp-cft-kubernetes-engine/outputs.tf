output "cluster_id" {
  value       = one(module.resource[*].cluster_id)
  description = "Cluster ID"
}

output "name" {
  value       = one(module.resource[*].name)
  description = "Cluster name"
}

output "type" {
  value       = one(module.resource[*].type)
  description = "Cluster type (regional / zonal)"
}

output "location" {
  value       = one(module.resource[*].location)
  description = "Cluster location (region if regional cluster, zone if zonal cluster)"
}

output "region" {
  value       = one(module.resource[*].region)
  description = "Cluster region"
}

output "zones" {
  value       = one(module.resource[*].zones)
  description = "List of zones in which the cluster resides"
}

output "endpoint" {
  value       = one(module.resource[*].endpoint)
  description = "Cluster endpoint"
  sensitive   = true
}

output "endpoint_dns" {
  value       = one(module.resource[*].endpoint_dns)
  description = "Cluster endpoint DNS"
}

output "min_master_version" {
  value       = one(module.resource[*].min_master_version)
  description = "Minimum master kubernetes version"
}

output "logging_service" {
  value       = one(module.resource[*].logging_service)
  description = "Logging service used"
}

output "monitoring_service" {
  value       = one(module.resource[*].monitoring_service)
  description = "Monitoring service used"
}

output "master_authorized_networks_config" {
  value       = one(module.resource[*].master_authorized_networks_config)
  description = "Networks from which access to master is permitted"
}

output "master_version" {
  value       = one(module.resource[*].master_version)
  description = "Current master kubernetes version"
}

output "ca_certificate" {
  value       = one(module.resource[*].ca_certificate)
  description = "Cluster ca certificate (base64 encoded)"
  sensitive   = true
}

output "network_policy_enabled" {
  value       = one(module.resource[*].network_policy_enabled)
  description = "Whether network policy enabled"
}

output "http_load_balancing_enabled" {
  value       = one(module.resource[*].http_load_balancing_enabled)
  description = "Whether http load balancing enabled"
}

output "horizontal_pod_autoscaling_enabled" {
  value       = one(module.resource[*].horizontal_pod_autoscaling_enabled)
  description = "Whether horizontal pod autoscaling enabled"
}

output "vertical_pod_autoscaling_enabled" {
  value       = one(module.resource[*].vertical_pod_autoscaling_enabled)
  description = "Whether vertical pod autoscaling enabled"
}

output "node_pools_names" {
  value       = one(module.resource[*].node_pools_names)
  description = "List of node pools names"
}

output "node_pools_versions" {
  value       = one(module.resource[*].node_pools_versions)
  description = "Node pool versions by node pool name"
}

output "service_account" {
  value       = one(module.resource[*].service_account)
  description = "The service account to default running nodes as if not overridden in `node_pools`."
}

output "instance_group_urls" {
  value       = one(module.resource[*].instance_group_urls)
  description = "List of GKE generated instance groups"
}

output "release_channel" {
  value       = one(module.resource[*].release_channel)
  description = "The release channel of this cluster"
}

output "gateway_api_channel" {
  value       = one(module.resource[*].gateway_api_channel)
  description = "The gateway api channel of this cluster."
}

output "identity_namespace" {
  value       = one(module.resource[*].identity_namespace)
  description = "Workload Identity pool"
}

output "tpu_ipv4_cidr_block" {
  value       = one(module.resource[*].tpu_ipv4_cidr_block)
  description = "The IP range in CIDR notation used for the TPUs"
}

output "mesh_certificates_config" {
  value       = one(module.resource[*].mesh_certificates_config)
  description = "Mesh certificates configuration"
}

output "master_ipv4_cidr_block" {
  value       = one(module.resource[*].master_ipv4_cidr_block)
  description = "The IP range in CIDR notation used for the hosted master network"
}

output "peering_name" {
  value       = one(module.resource[*].peering_name)
  description = "The name of the peering between this cluster and the Google owned VPC."
}

output "dns_cache_enabled" {
  value       = one(module.resource[*].dns_cache_enabled)
  description = "Whether DNS Cache enabled"
}

output "identity_service_enabled" {
  value       = one(module.resource[*].identity_service_enabled)
  description = "Whether Identity Service is enabled"
}

output "intranode_visibility_enabled" {
  value       = one(module.resource[*].intranode_visibility_enabled)
  description = "Whether intra-node visibility is enabled"
}

output "secret_manager_addon_enabled" {
  value       = one(module.resource[*].secret_manager_addon_enabled)
  description = "Whether Secret Manager add-on is enabled"
}

output "fleet_membership" {
  value       = one(module.resource[*].fleet_membership)
  description = "Fleet membership (if registered)"
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  description = "GCP metadata labels; these are distinct from Compute Engine network tags."
  value       = module.label.labels
}
