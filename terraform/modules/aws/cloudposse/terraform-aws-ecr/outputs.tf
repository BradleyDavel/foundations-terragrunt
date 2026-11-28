output "registry_id" {
  value       = module.this.enabled ? try(aws_ecr_repository.name[local.image_names[0]].registry_id, "") : ""
  description = "Registry ID"
}

output "repository_name" {
  value       = module.this.enabled ? try(aws_ecr_repository.name[local.image_names[0]].name, "") : ""
  description = "Name of first repository created"
}

output "repository_url" {
  value       = module.this.enabled ? try(aws_ecr_repository.name[local.image_names[0]].repository_url, "") : ""
  description = "URL of first repository created"
}

output "repository_arn" {
  value       = module.this.enabled ? try(aws_ecr_repository.name[local.image_names[0]].arn, "") : ""
  description = "ARN of first repository created"
}

output "repository_url_map" {
  value = zipmap(
    values(aws_ecr_repository.name)[*].name,
    values(aws_ecr_repository.name)[*].repository_url
  )
  description = "Map of repository names to repository URLs"
}

output "repository_arn_map" {
  value = zipmap(
    values(aws_ecr_repository.name)[*].name,
    values(aws_ecr_repository.name)[*].arn
  )
  description = "Map of repository names to repository ARNs"
}

# =============================================================================
# Pull-Through Cache Outputs
# =============================================================================

output "ecr_registry_url" {
  value       = module.this.enabled ? "${one(data.aws_caller_identity.current[*].account_id)}.dkr.ecr.${one(data.aws_region.current[*].name)}.amazonaws.com" : ""
  description = "The ECR registry URL"
}

output "pull_through_cache_docker_hub_prefix" {
  value       = module.this.enabled && var.pull_through_cache_docker_hub_enabled ? "${one(data.aws_caller_identity.current[*].account_id)}.dkr.ecr.${one(data.aws_region.current[*].name)}.amazonaws.com/${var.pull_through_cache_docker_hub_prefix}" : ""
  description = "Full prefix for Docker Hub images via pull-through cache"
}

output "pull_through_cache_ecr_public_prefix" {
  value       = module.this.enabled && var.pull_through_cache_ecr_public_enabled ? "${one(data.aws_caller_identity.current[*].account_id)}.dkr.ecr.${one(data.aws_region.current[*].name)}.amazonaws.com/${var.pull_through_cache_ecr_public_prefix}" : ""
  description = "Full prefix for ECR Public images via pull-through cache"
}

output "pull_through_cache_quay_prefix" {
  value       = module.this.enabled && var.pull_through_cache_quay_enabled ? "${one(data.aws_caller_identity.current[*].account_id)}.dkr.ecr.${one(data.aws_region.current[*].name)}.amazonaws.com/${var.pull_through_cache_quay_prefix}" : ""
  description = "Full prefix for Quay images via pull-through cache"
}

output "pull_through_cache_ghcr_prefix" {
  value       = module.this.enabled && var.pull_through_cache_ghcr_enabled ? "${one(data.aws_caller_identity.current[*].account_id)}.dkr.ecr.${one(data.aws_region.current[*].name)}.amazonaws.com/${var.pull_through_cache_ghcr_prefix}" : ""
  description = "Full prefix for GHCR images via pull-through cache"
}
