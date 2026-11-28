output "instance_name" {
  value       = one(module.resource[*].instance_name)
  description = "The instance name for the master instance"
}

output "public_ip_address" {
  value       = one(module.resource[*].public_ip_address)
  description = "The first public (PRIMARY) IPv4 address assigned for the master instance"
}

output "private_ip_address" {
  value       = one(module.resource[*].private_ip_address)
  description = "The first private (PRIVATE) IPv4 address assigned for the master instance"
}

output "instance_ip_address" {
  value       = one(module.resource[*].instance_ip_address)
  description = "The IPv4 address assigned for the master instance"
}

output "instance_first_ip_address" {
  value       = one(module.resource[*].instance_first_ip_address)
  description = "The first IPv4 address of the addresses assigned."
}

output "instance_connection_name" {
  value       = one(module.resource[*].instance_connection_name)
  description = "The connection name of the master instance to be used in connection strings"
}

output "instance_self_link" {
  value       = one(module.resource[*].instance_self_link)
  description = "The URI of the master instance"
}

output "instance_server_ca_cert" {
  value       = one(module.resource[*].instance_server_ca_cert)
  description = "The CA certificate information used to connect to the SQL instance via SSL"
  sensitive   = true
}

output "instance_service_account_email_address" {
  value       = one(module.resource[*].instance_service_account_email_address)
  description = "The service account email address assigned to the master instance"
}

output "instance_psc_attachment" {
  value       = one(module.resource[*].instance_psc_attachment)
  description = "The psc_service_attachment_link created for the master instance"
}

output "replicas_instance_first_ip_addresses" {
  value       = one(module.resource[*].replicas_instance_first_ip_addresses)
  description = "The first IPv4 addresses of the addresses assigned for the replica instances"
}

output "replicas_instance_connection_names" {
  value       = one(module.resource[*].replicas_instance_connection_names)
  description = "The connection names of the replica instances to be used in connection strings"
}

output "replicas_instance_self_links" {
  value       = one(module.resource[*].replicas_instance_self_links)
  description = "The URIs of the replica instances"
}

output "replicas_instance_server_ca_certs" {
  value       = one(module.resource[*].replicas_instance_server_ca_certs)
  description = "The CA certificates information used to connect to the replica instances via SSL"
  sensitive   = true
}

output "replicas_instance_psc_attachments" {
  value       = one(module.resource[*].replicas_instance_psc_attachments)
  description = "The psc_service_attachment_links created for the replica instances"
}

output "replicas_instance_service_account_email_addresses" {
  value       = one(module.resource[*].replicas_instance_service_account_email_addresses)
  description = "The service account email addresses assigned to the replica instances"
}

output "read_replica_instance_names" {
  value       = one(module.resource[*].read_replica_instance_names)
  description = "The instance names for the read replica instances"
}

output "generated_user_password" {
  value       = one(module.resource[*].generated_user_password)
  description = "The auto generated default user password if not input password was provided"
  sensitive   = true
}

output "additional_users" {
  value       = one(module.resource[*].additional_users)
  description = "List of maps of additional users and passwords"
  sensitive   = true
}

output "additional_user_passwords_map" {
  value       = one(module.resource[*].additional_user_passwords_map)
  description = "Map of auto generated passwords for the additional users"
  sensitive   = true
}

output "iam_users" {
  value       = one(module.resource[*].iam_users)
  description = "The list of the IAM users with access to the CloudSQL instance"
}

output "primary" {
  value       = one(module.resource[*].primary)
  description = "The `google_sql_database_instance` resource representing the primary instance"
  sensitive   = true
}

output "replicas" {
  value       = one(module.resource[*].replicas)
  description = "A list of `google_sql_database_instance` resources representing the replicas"
  sensitive   = true
}

output "instances" {
  value       = one(module.resource[*].instances)
  description = "A list of all `google_sql_database_instance` resources we've created"
  sensitive   = true
}

output "dns_name" {
  value       = one(module.resource[*].dns_name)
  description = "DNS name of the instance endpoint"
}

output "env_vars" {
  value       = one(module.resource[*].env_vars)
  description = "Exported environment variables"
}

output "apphub_service_uri" {
  value       = one(module.resource[*].apphub_service_uri)
  description = "Service URI in CAIS style to be used by Apphub."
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
