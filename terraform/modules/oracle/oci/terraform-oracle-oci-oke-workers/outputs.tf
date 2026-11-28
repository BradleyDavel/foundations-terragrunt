output "worker_pools" {
  value       = one(module.resource[*].worker_pools)
  description = "Created worker pools (mode != 'instance')"
}
output "worker_instances" {
  value       = one(module.resource[*].worker_instances)
  description = "Created worker pools (mode == 'instance')"
}
output "worker_pool_ids" {
  value       = one(module.resource[*].worker_pool_ids)
  description = "Created worker pool IDs"
}
output "worker_pool_ips" {
  value       = one(module.resource[*].worker_pool_ips)
  description = "Created worker instance private IPs by pool for available modes ('node-pool', 'instance')."
}
output "worker_count_expected" {
  value       = one(module.resource[*].worker_count_expected)
  description = "# of nodes expected from created worker pools"
}
output "worker_drain_expected" {
  value       = one(module.resource[*].worker_drain_expected)
  description = "# of nodes expected to be draining in worker pools"
}
output "worker_pool_autoscale_expected" {
  value       = one(module.resource[*].worker_pool_autoscale_expected)
  description = "# of worker pools expected with autoscale enabled from created worker pools"
}
output "worker_gpu_memory_clusters" {
  value       = one(module.resource[*].worker_gpu_memory_clusters)
  description = "Created GPU Memory Clusters keyed by '<pool_name>###<gpu_memory_fabric_id>'."
}
output "worker_gpu_memory_cluster_ids" {
  value       = one(module.resource[*].worker_gpu_memory_cluster_ids)
  description = "OCIDs of created GPU Memory Clusters keyed by '<pool_name>###<gpu_memory_fabric_id>'."
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
