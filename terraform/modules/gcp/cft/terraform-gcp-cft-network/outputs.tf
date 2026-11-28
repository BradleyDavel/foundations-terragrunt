output "network" {
  value       = one(module.resource[*].network)
  description = "The created network"
}

output "subnets" {
  value       = one(module.resource[*].subnets)
  description = "A map with keys of form subnet_region/subnet_name and values being the outputs of the google_compute_subnetwork resources used to create corresponding subnets."
}

output "subnets_by_region_purpose" {
  value       = one(module.resource[*].subnets_by_region_purpose)
  description = "A list of subnet summary objects containing id, purpose, and region extracted from the subnets map."
}

output "network_name" {
  value       = one(module.resource[*].network_name)
  description = "The name of the VPC being created"
}

output "network_id" {
  value       = one(module.resource[*].network_id)
  description = "The ID of the VPC being created"
}

output "network_self_link" {
  value       = one(module.resource[*].network_self_link)
  description = "The URI of the VPC being created"
}

output "project_id" {
  value       = one(module.resource[*].project_id)
  description = "VPC project id"
}

output "subnets_names" {
  value       = one(module.resource[*].subnets_names)
  description = "The names of the subnets being created"
}

output "subnets_ids" {
  value       = one(module.resource[*].subnets_ids)
  description = "The IDs of the subnets being created"
}

output "subnets_ips" {
  value       = one(module.resource[*].subnets_ips)
  description = "The IPs and CIDRs of the subnets being created"
}

output "subnets_self_links" {
  value       = one(module.resource[*].subnets_self_links)
  description = "The self-links of subnets being created"
}

output "subnets_regions" {
  value       = one(module.resource[*].subnets_regions)
  description = "The region where the subnets will be created"
}

output "subnets_private_access" {
  value       = one(module.resource[*].subnets_private_access)
  description = "Whether the subnets will have access to Google API's without a public IP"
}

output "subnets_flow_logs" {
  value       = one(module.resource[*].subnets_flow_logs)
  description = "Whether the subnets will have VPC flow logs enabled"
}

output "subnets_secondary_ranges" {
  value       = one(module.resource[*].subnets_secondary_ranges)
  description = "The secondary ranges associated with these subnets"
}

output "route_names" {
  value       = one(module.resource[*].route_names)
  description = "The route names associated with this VPC"
}

output "subnets_overview" {
  value       = one(module.resource[*].subnets_overview)
  description = "A high-level overview of the created subnets and their core addressing/routing attributes such as id, purpose,ip_cidr_range and region extracted from the subnets map."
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
