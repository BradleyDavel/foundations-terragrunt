variable "certificates" {
  description = <<-EOT
Map of ACM certificate requests to create.

Each entry creates:
- aws_acm_certificate
- (optionally) Route53 DNS validation records (DNS validation + public cert)
- (optionally) aws_acm_certificate_validation waiter if wait_for_certificate_issued=true
EOT

  type = map(object({
    domain_name = string

    subject_alternative_names = optional(list(string), [])
    validation_method         = optional(string, "DNS") # DNS or EMAIL

    process_domain_validation_options = optional(bool, true)
    ttl                               = optional(string, "300")
    wait_for_certificate_issued       = optional(bool, false)

    zone_name = optional(string, "")
    zone_id   = optional(string, null)

    certificate_export                          = optional(bool, false)
    certificate_transparency_logging_preference = optional(bool, true)
    certificate_authority_arn                   = optional(string, null)
    key_algorithm                               = optional(string, null)
  }))

  default = {}

  validation {
    condition = length([
      for k, c in var.certificates : k
      if can(regex("[A-Z]", c.domain_name))
    ]) == 0
    error_message = "All domain_name values must be lower-case."
  }

  validation {
    condition = length(flatten([
      for k, c in var.certificates : [
        for san in try(c.subject_alternative_names, []) : san
        if can(regex("[A-Z]", san))
      ]
    ])) == 0
    error_message = "All subject_alternative_names (SANs) must be lower-case."
  }

  validation {
    condition = length([
      for k, c in var.certificates : k
      if !contains(["DNS", "EMAIL"], upper(try(c.validation_method, "DNS")))
    ]) == 0
    error_message = "validation_method must be DNS or EMAIL."
  }
}
