output "address_spaces" {
  value = try(module.resource[0].address_spaces, null)
}

output "name" {
  value = try(module.resource[0].name, null)
}

output "peerings" {
  value = try(module.resource[0].peerings, null)
}

output "resource" {
  value = try(module.resource[0].resource, null)
}

output "resource_id" {
  value = try(module.resource[0].resource_id, null)
}

output "subnets" {
  value = try(module.resource[0].subnets, null)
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
