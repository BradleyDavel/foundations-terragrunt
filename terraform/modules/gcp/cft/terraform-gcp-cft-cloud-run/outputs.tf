output "service_uri" {
  value       = one(module.resource[*].service_uri)
  description = "The main URI in which this Service is serving traffic."
}

output "creator" {
  value       = one(module.resource[*].creator)
  description = "Email address of the authenticated creator."
}

output "last_modifier" {
  value       = one(module.resource[*].last_modifier)
  description = "Email address of the last authenticated modifier."
}

output "observed_generation" {
  value       = one(module.resource[*].observed_generation)
  description = "The generation of this Service currently serving traffic."
}

output "latest_ready_revision" {
  value       = one(module.resource[*].latest_ready_revision)
  description = "Name of the latest revision that is serving traffic. See comments in reconciling for additional information on reconciliation process in Cloud Run."
}

output "latest_created_revision" {
  value       = one(module.resource[*].latest_created_revision)
  description = "Name of the last created revision. See comments in reconciling for additional information on reconciliation process in Cloud Run."
}

output "effective_annotations" {
  value       = one(module.resource[*].effective_annotations)
  description = "All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services."
}

output "traffic_statuses" {
  value       = one(module.resource[*].traffic_statuses)
  description = "Detailed status information for corresponding traffic targets."
}

output "service_account_id" {
  value       = one(module.resource[*].service_account_id)
  description = "Service account id and email"
}

output "service_name" {
  value       = one(module.resource[*].service_name)
  description = "Name of the created service"
}

output "revision" {
  value       = one(module.resource[*].revision)
  description = "Deployed revision for the service (Full Resource Name)"
}

output "service_url" {
  value       = one(module.resource[*].service_url)
  description = "The URL on which the deployed service is available"
}

output "project_id" {
  value       = one(module.resource[*].project_id)
  description = "Google Cloud project in which the service was created"
}

output "location" {
  value       = one(module.resource[*].location)
  description = "Location in which the Cloud Run service was created"
}

output "service_id" {
  value       = one(module.resource[*].service_id)
  description = "Unique Identifier for the created service"
}

output "service_status" {
  value       = one(module.resource[*].service_status)
  description = "Status of the created service"
}

output "apphub_service_uri" {
  value       = one(module.resource[*].apphub_service_uri)
  description = "Service URI in CAIS style to be used by Apphub."
}

output "domain_map_id" {
  value       = one(module.resource[*].domain_map_id)
  description = "Unique Identifier for the created domain map"
}

output "domain_map_status" {
  value       = one(module.resource[*].domain_map_status)
  description = "Status of Domain mapping"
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
