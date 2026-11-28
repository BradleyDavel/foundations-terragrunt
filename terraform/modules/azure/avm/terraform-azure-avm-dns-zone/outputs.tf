output "a_record_outputs" {
  value = try(module.resource[0].a_record_outputs, null)
}

output "aaaa_record_outputs" {
  value = try(module.resource[0].aaaa_record_outputs, null)
}

output "caa_record_outputs" {
  value = try(module.resource[0].caa_record_outputs, null)
}

output "cname_record_outputs" {
  value = try(module.resource[0].cname_record_outputs, null)
}

output "max_number_of_record_sets" {
  value = try(module.resource[0].max_number_of_record_sets, null)
}

output "mx_record_outputs" {
  value = try(module.resource[0].mx_record_outputs, null)
}

output "name_servers" {
  value = try(module.resource[0].name_servers, null)
}

output "ns_record_outputs" {
  value = try(module.resource[0].ns_record_outputs, null)
}

output "number_of_record_sets" {
  value = try(module.resource[0].number_of_record_sets, null)
}

output "ptr_record_outputs" {
  value = try(module.resource[0].ptr_record_outputs, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "srv_record_outputs" {
  value = try(module.resource[0].srv_record_outputs, null)
}

output "txt_record_outputs" {
  value = try(module.resource[0].txt_record_outputs, null)
}

output "label_context" {
  value = module.label.context
}

output "label_id" {
  value = var.name
}

output "label_tags" {
  value = module.label.tags
}
