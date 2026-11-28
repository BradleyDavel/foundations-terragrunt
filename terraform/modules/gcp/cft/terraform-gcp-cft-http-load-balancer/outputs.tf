output "backend_services" {
  value       = one(module.resource[*].backend_services)
  description = "The backend service resources."
  sensitive   = true // can contain sensitive iap_config
}

output "external_ip" {
  value       = one(module.resource[*].external_ip)
  description = "The external IPv4 assigned to the global fowarding rule."
}

output "external_ipv6_address" {
  value       = one(module.resource[*].external_ipv6_address)
  description = "The external IPv6 assigned to the global fowarding rule."
}

output "ipv6_enabled" {
  value       = one(module.resource[*].ipv6_enabled)
  description = "Whether IPv6 configuration is enabled on this load-balancer"
}

output "http_proxy" {
  value       = one(module.resource[*].http_proxy)
  description = "The HTTP proxy used by this module."
}

output "https_proxy" {
  value       = one(module.resource[*].https_proxy)
  description = "The HTTPS proxy used by this module."
}

output "url_map" {
  value       = one(module.resource[*].url_map)
  description = "The default URL map used by this module."
}

output "ssl_certificate_created" {
  value       = one(module.resource[*].ssl_certificate_created)
  description = "The SSL certificate create from key/pem"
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
