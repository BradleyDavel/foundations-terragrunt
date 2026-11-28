# This compartment owns the resources below; tenancy-wide IAM and governance keep one owner in the home region.
locals {
  oci_compartment_name = "management"
  oci_compartment_ocid = "<compartment-ocid>"
}
