locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/oracle/oci/terraform-oracle-oci-oke-cluster"
  compartment_vars = read_terragrunt_config(find_in_parent_folders("compartment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
}

inputs = {
  compartment_id                    = local.compartment_vars.locals.oci_compartment_ocid
  state_id                          = "${local.product_vars.locals.product_name}-${local.region_vars.locals.oci_region_code}-${local.environment_vars.locals.environment}"
  cluster_kms_key_id                = "<cluster-kms-key-id>"
  cluster_type                      = "BASIC_CLUSTER"
  cni_type                          = "flannel"
  ip_families                       = ["IPv4"]
  control_plane_is_public           = false
  control_plane_nsg_ids             = ["<control-plane-nsg-ocid>"]
  assign_public_ip_to_control_plane = false
  control_plane_subnet_id           = "<control-plane-subnet-id>"
  image_signing_keys                = []
  kubernetes_version                = "<kubernetes-version>"
  pods_cidr                         = "<pods-cidr>"
  service_lb_subnet_id              = "<service-lb-subnet-id>"
  services_cidr                     = "<services-cidr>"
  tag_namespace                     = "oke"
  use_defined_tags                  = "false"
  use_signed_images                 = false
  vcn_id                            = "<vcn-id>"
  backend_nsg_ids                   = ["<backend-nsg-ocid>"]
  cluster_defined_tags              = {}
  cluster_freeform_tags             = {}
  persistent_volume_defined_tags    = {}
  persistent_volume_freeform_tags   = {}
  service_lb_defined_tags           = {}
  service_lb_freeform_tags          = {}
  oidc_discovery_enabled            = true
  oidc_token_auth_enabled           = false
  oidc_token_authentication_config  = {}

  # Optional inputs retain module defaults; root.hcl supplies naming_context.
  # cluster_name = null
  # naming_context = {}
}
