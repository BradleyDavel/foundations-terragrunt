locals {
  enabled = module.this.enabled

  # Only consider entries with a non-empty domain_name
  certificates = local.enabled ? {
    for k, c in var.certificates :
    k => c
    if try(c.domain_name, "") != ""
  } : {}

  # Public vs private per cert (PCA ARN set => private)
  public_enabled = {
    for k, c in local.certificates :
    k => (try(c.certificate_authority_arn, null) == null)
  }

  private_enabled = {
    for k, c in local.certificates :
    k => !local.public_enabled[k]
  }

  # Only process DNS validation records for public certs with DNS validation enabled
  process_domain_validation_options = {
    for k, c in local.certificates :
    k => (
      local.enabled &&
      try(c.process_domain_validation_options, true) &&
      upper(try(c.validation_method, "DNS")) == "DNS" &&
      local.public_enabled[k]
    )
  }

  # Normalize zone name (ensure trailing dot); if not set, default to "<domain_name>."
  zone_name = {
    for k, c in local.certificates :
    k => (
      try(c.zone_name, "") == ""
      ? "${c.domain_name}."
      : (
        endswith(c.zone_name, ".") ? c.zone_name : "${c.zone_name}."
      )
    )
  }

  # Deterministic validation domains per cert (keys known at plan-time)
  validation_domains = {
    for k, c in local.certificates :
    k => toset(concat([c.domain_name], try(c.subject_alternative_names, [])))
  }

  # ACM provides record values after refresh/apply; map by domain per cert
  domain_validation_options_by_domain = {
    for k, c in local.certificates :
    k => {
      for dvo in try(aws_acm_certificate.default[k].domain_validation_options, []) :
      dvo.domain_name => dvo
    }
  }

  # Flatten Route53 record desired instances:
  # key = "<cert_key>|<domain>"
  r53_records = merge([
    for cert_key, domains in local.validation_domains :
    local.process_domain_validation_options[cert_key] ? {
      for d in domains :
      "${cert_key}|${d}" => {
        cert_key = cert_key
        domain   = d
        ttl      = try(local.certificates[cert_key].ttl, "300")
      }
    } : {}
  ]...)
}

resource "aws_acm_certificate" "default" {
  for_each = local.certificates

  domain_name               = each.value.domain_name
  validation_method         = local.public_enabled[each.key] ? upper(try(each.value.validation_method, "DNS")) : null
  subject_alternative_names = try(each.value.subject_alternative_names, [])
  certificate_authority_arn = try(each.value.certificate_authority_arn, null)
  key_algorithm             = try(each.value.key_algorithm, null)

  options {
    certificate_transparency_logging_preference = try(each.value.certificate_transparency_logging_preference, true) ? "ENABLED" : "DISABLED"
    export                                      = try(each.value.certificate_export, false) ? "ENABLED" : "DISABLED"
  }

  tags = module.this.tags

  lifecycle {
    create_before_destroy = true
  }
}

data "aws_route53_zone" "default" {
  provider = aws.shared

  for_each = {
    for k, c in local.certificates : k => c
    if local.process_domain_validation_options[k]
  }

  zone_id      = try(each.value.zone_id, null)
  name         = try(length(try(each.value.zone_id, "")), 0) == 0 ? local.zone_name[each.key] : null
  private_zone = local.private_enabled[each.key]
}

resource "aws_route53_record" "default" {
  provider = aws.shared

  for_each = local.r53_records

  zone_id         = data.aws_route53_zone.default[each.value.cert_key].zone_id
  ttl             = each.value.ttl
  allow_overwrite = true

  name = local.domain_validation_options_by_domain[each.value.cert_key][each.value.domain].resource_record_name
  type = local.domain_validation_options_by_domain[each.value.cert_key][each.value.domain].resource_record_type
  records = [
    local.domain_validation_options_by_domain[each.value.cert_key][each.value.domain].resource_record_value
  ]
}

resource "aws_acm_certificate_validation" "default" {
  for_each = {
    for k, c in local.certificates : k => c
    if local.process_domain_validation_options[k] && try(c.wait_for_certificate_issued, false)
  }

  certificate_arn = aws_acm_certificate.default[each.key].arn

  validation_record_fqdns = [
    for rk, r in aws_route53_record.default :
    r.fqdn if startswith(rk, "${each.key}|")
  ]
}
