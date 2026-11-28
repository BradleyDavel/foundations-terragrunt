output "id" {
  value       = module.redis.id
  description = "Redis cluster ID"
}

output "endpoint" {
  value       = module.redis.endpoint
  description = "Redis primary endpoint address"
}

output "reader_endpoint_address" {
  value       = module.redis.reader_endpoint_address
  description = "Redis reader endpoint address"
}

output "port" {
  value       = module.redis.port
  description = "Redis port"
}

output "security_group_id" {
  value       = module.redis.security_group_id
  description = "ID of the security group created for the cluster"
}

output "security_group_name" {
  value       = module.redis.security_group_name
  description = "Name of the security group created for the cluster"
}

output "arn" {
  value       = module.redis.arn
  description = "ElastiCache Replication Group ARN"
}

output "member_clusters" {
  value       = module.redis.member_clusters
  description = "Redis cluster members"
}

output "engine_version_actual" {
  value       = module.redis.engine_version_actual
  description = "Running version of the cache engine"
}

output "secret_arn" {
  value       = length(aws_secretsmanager_secret.redis) > 0 ? aws_secretsmanager_secret.redis[0].arn : null
  description = "ARN of the Secrets Manager secret holding CACHE_HOST and CACHE_PASSWORD"
}
