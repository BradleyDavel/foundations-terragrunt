output "cdn_endpoint_custom_domains" {
  value = try(module.resource[0].cdn_endpoint_custom_domains, null)
}

output "cdn_endpoints" {
  value = try(module.resource[0].cdn_endpoints, null)
}

output "frontdoor_custom_domains" {
  value = try(module.resource[0].frontdoor_custom_domains, null)
}

output "frontdoor_endpoints" {
  value = try(module.resource[0].frontdoor_endpoints, null)
}

output "frontdoor_firewall_policies" {
  value = try(module.resource[0].frontdoor_firewall_policies, null)
}

output "frontdoor_origin_groups" {
  value = try(module.resource[0].frontdoor_origin_groups, null)
}

output "frontdoor_origins" {
  value = try(module.resource[0].frontdoor_origins, null)
}

output "frontdoor_rule_sets" {
  value = try(module.resource[0].frontdoor_rule_sets, null)
}

output "frontdoor_rules" {
  value = try(module.resource[0].frontdoor_rules, null)
}

output "frontdoor_security_policies" {
  value = try(module.resource[0].frontdoor_security_policies, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "resource_name" {
  value = try(module.resource[0].resource_name, null)
}

output "system_assigned_mi_principal_id" {
  value = try(module.resource[0].system_assigned_mi_principal_id, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = module.label.id
}

output "label_tags" {
  value = module.label.tags
}
