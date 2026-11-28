# Multi-cert outputs (maps keyed by var.certificates key)

output "ids" {
  description = "Map of ACM certificate IDs"
  value       = { for k, c in aws_acm_certificate.default : k => c.id }
}

output "arns" {
  description = "Map of ACM certificate ARNs"
  value       = { for k, c in aws_acm_certificate.default : k => c.arn }
}

output "domain_validation_options" {
  description = "Map of ACM domain validation options per certificate (CNAMEs for DNS validation)"
  value       = { for k, c in aws_acm_certificate.default : k => c.domain_validation_options }
}

output "validation_ids" {
  description = "Map of certificate validation IDs (only present when wait_for_certificate_issued=true and DNS validation is processed)"
  value       = { for k, v in aws_acm_certificate_validation.default : k => v.id }
}

output "validation_certificate_arns" {
  description = "Map of certificate ARNs from aws_acm_certificate_validation per certificate"
  value       = { for k, v in aws_acm_certificate_validation.default : k => v.certificate_arn }
}

# Optional: convenience outputs for the common single-cert case.
# If there is exactly one certificate, these return that cert's value; otherwise null.

locals {
  cert_keys  = keys(var.certificates)
  single_key = length(local.cert_keys) == 1 ? local.cert_keys[0] : null
}

output "id" {
  description = "Single certificate ID (only when exactly one cert is defined)"
  value       = local.single_key != null ? aws_acm_certificate.default[local.single_key].id : null
}

output "arn" {
  description = "Single certificate ARN (only when exactly one cert is defined)"
  value       = local.single_key != null ? aws_acm_certificate.default[local.single_key].arn : null
}

output "validation_id" {
  description = "Single certificate validation ID (only when exactly one cert is defined and validation resource exists)"
  value       = local.single_key != null && contains(keys(aws_acm_certificate_validation.default), local.single_key) ? aws_acm_certificate_validation.default[local.single_key].id : null
}

output "validation_certificate_arn" {
  description = "Single certificate validation certificate ARN (only when exactly one cert is defined and validation resource exists)"
  value       = local.single_key != null && contains(keys(aws_acm_certificate_validation.default), local.single_key) ? aws_acm_certificate_validation.default[local.single_key].certificate_arn : null
}
