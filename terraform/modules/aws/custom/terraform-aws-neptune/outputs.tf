output "cluster_id" {
  description = "Neptune cluster identifier."
  value       = aws_neptune_cluster.this.id
}

output "cluster_arn" {
  description = "Neptune cluster ARN."
  value       = aws_neptune_cluster.this.arn
}

output "cluster_resource_id" {
  description = "Immutable Neptune cluster resource identifier."
  value       = aws_neptune_cluster.this.cluster_resource_id
}

output "endpoint" {
  description = "Writer endpoint for the Neptune cluster."
  value       = aws_neptune_cluster.this.endpoint
}

output "reader_endpoint" {
  description = "Reader endpoint for the Neptune cluster."
  value       = aws_neptune_cluster.this.reader_endpoint
}

output "port" {
  description = "Neptune connection port."
  value       = aws_neptune_cluster.this.port
}

output "security_group_id" {
  description = "Security group attached to the Neptune cluster."
  value       = aws_security_group.neptune.id
}

output "instance_ids" {
  description = "Neptune instance identifiers."
  value       = aws_neptune_cluster_instance.this[*].id
}

output "start_schedule_name" {
  description = "EventBridge Scheduler start schedule name."
  value       = try(aws_scheduler_schedule.start[0].name, null)
}

output "stop_schedule_name" {
  description = "EventBridge Scheduler stop schedule name."
  value       = try(aws_scheduler_schedule.stop[0].name, null)
}
