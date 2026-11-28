output "a_record_outputs" {
  value = try(module.resource[0].a_record_outputs, null)
}

output "aaaa_record_outputs" {
  value = try(module.resource[0].aaaa_record_outputs, null)
}

output "cname_record_outputs" {
  value = try(module.resource[0].cname_record_outputs, null)
}

output "mx_record_outputs" {
  value = try(module.resource[0].mx_record_outputs, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "ptr_record_outputs" {
  value = try(module.resource[0].ptr_record_outputs, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "soa_record_outputs" {
  value = try(module.resource[0].soa_record_outputs, null)
}

output "srv_record_outputs" {
  value = try(module.resource[0].srv_record_outputs, null)
}

output "txt_record_outputs" {
  value = try(module.resource[0].txt_record_outputs, null)
}

output "virtual_network_link_outputs" {
  value = try(module.resource[0].virtual_network_link_outputs, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = var.domain_name
}

output "label_tags" {
  value = module.label.tags
}
