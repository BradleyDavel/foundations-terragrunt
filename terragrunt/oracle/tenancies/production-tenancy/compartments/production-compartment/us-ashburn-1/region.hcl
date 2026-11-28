# Regional _global spans products in this compartment.
# Central networking, DNS, registries and transit remain in the shared tenancy.
# Tenancy-wide resources have one owner in the home region.
locals {
  oci_region                  = "us-ashburn-1"
  oci_region_code             = "iad"
  availability_domains        = { "1" = "<availability-domain-1>", "2" = "<availability-domain-2>", "3" = "<availability-domain-3>" }
  availability_domain_numbers = [1, 2, 3]
}
