# Management scope: security and billing only; no application workloads or workload network attachments.
locals {
  oci_region                  = "uk-london-1"
  oci_region_code             = "lhr"
  availability_domains        = { "1" = "<availability-domain-1>", "2" = "<availability-domain-2>", "3" = "<availability-domain-3>" }
  availability_domain_numbers = [1, 2, 3]
}
