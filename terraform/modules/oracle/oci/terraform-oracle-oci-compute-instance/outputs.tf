output "instances_summary" {
  value       = one(module.resource[*].instances_summary)
  description = "Private and Public IPs for each instance."
}
output "instance_id" {
  value       = one(module.resource[*].instance_id)
  description = "ocid of created instances. "
}
output "private_ip" {
  value       = one(module.resource[*].private_ip)
  description = "Private IPs of created instances. "
}
output "public_ip" {
  value       = one(module.resource[*].public_ip)
  description = "Public IPs of created instances. "
}
output "instance_username" {
  value       = one(module.resource[*].instance_username)
  description = "Usernames to login to Windows instance. "
}
output "instance_password" {
  value       = one(module.resource[*].instance_password)
  description = "Passwords to login to Windows instance. "
  sensitive   = true
}
output "instance_all_attributes" {
  value       = one(module.resource[*].instance_all_attributes)
  description = "all attributes of created instance"
}
output "public_ip_all_attributes" {
  value       = one(module.resource[*].public_ip_all_attributes)
  description = "all attributes of created public ip"
}
output "private_ips_all_attributes" {
  value       = one(module.resource[*].private_ips_all_attributes)
  description = "all attributes of created private ips"
}
output "vnic_attachment_all_attributes" {
  value       = one(module.resource[*].vnic_attachment_all_attributes)
  description = "all attributes of created vnic attachments"
}
output "volume_all_attributes" {
  value       = one(module.resource[*].volume_all_attributes)
  description = "all attributes of created volumes"
}
output "volume_attachment_all_attributes" {
  value       = one(module.resource[*].volume_attachment_all_attributes)
  description = "all attributes of created volumes attachments"
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }
