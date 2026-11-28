output "vcn_id" {
  value       = one(module.resource[*].vcn_id)
  description = "id of vcn that is created"
}
output "nat_gateway_id" {
  value       = one(module.resource[*].nat_gateway_id)
  description = "id of nat gateway if it is created"
}
output "internet_gateway_id" {
  value       = one(module.resource[*].internet_gateway_id)
  description = "id of internet gateway if it is created"
}
output "service_gateway_id" {
  value       = one(module.resource[*].service_gateway_id)
  description = "id of service gateway if it is created"
}
output "ig_route_id" {
  value       = one(module.resource[*].ig_route_id)
  description = "id of internet gateway route table"
}
output "nat_route_id" {
  value       = one(module.resource[*].nat_route_id)
  description = "id of VCN NAT gateway route table"
}
output "nat_ipv4_igw_ipv6_route_id" {
  value       = one(module.resource[*].nat_ipv4_igw_ipv6_route_id)
  description = "id of VCN route table using NAT gateway for IPv4 and Internet Gateway for IPv6"
}
output "sgw_route_id" {
  value       = one(module.resource[*].sgw_route_id)
  description = "id of VCN Service gateway route table"
}
output "internet_gateway_all_attributes" {
  value       = one(module.resource[*].internet_gateway_all_attributes)
  description = "all attributes of created internet gateway"
}
output "ig_route_all_attributes" {
  value       = one(module.resource[*].ig_route_all_attributes)
  description = "all attributes of created ig route table"
}
output "lpg_all_attributes" {
  value       = one(module.resource[*].lpg_all_attributes)
  description = "all attributes of created lpg"
}
output "nat_gateway_all_attributes" {
  value       = one(module.resource[*].nat_gateway_all_attributes)
  description = "all attributes of created nat gateway"
}
output "nat_route_all_attributes" {
  value       = one(module.resource[*].nat_route_all_attributes)
  description = "all attributes of created nat gateway route table"
}
output "nat_ipv4_igw_ipv6_route_all_attributes" {
  value       = one(module.resource[*].nat_ipv4_igw_ipv6_route_all_attributes)
  description = "all attributes of created route table using NAT gateway for IPv4 and Internet Gateway for IPv6"
}
output "service_gateway_all_attributes" {
  value       = one(module.resource[*].service_gateway_all_attributes)
  description = "all attributes of created service gateway"
}
output "vcn_all_attributes" {
  value       = one(module.resource[*].vcn_all_attributes)
  description = "all attributes of created vcn"
}
output "subnet_id" {
  value = one(module.resource[*].subnet_id)
}
output "subnet_all_attributes" {
  value = one(module.resource[*].subnet_all_attributes)
}
output "default_security_list_id" {
  value = one(module.resource[*].default_security_list_id)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
