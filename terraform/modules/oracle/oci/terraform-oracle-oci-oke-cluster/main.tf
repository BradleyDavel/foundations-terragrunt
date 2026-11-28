# Upstream: https://github.com/oracle-terraform-modules/terraform-oci-oke/tree/v5.5.3/modules/cluster
# Commit: 06c13df0d21df0eef45c38495fd9b2b516de77ac
module "label" {
  source          = "../../custom/terraform-oracle-label"
  context         = var.naming_context
  name            = coalesce(var.cluster_name, try(var.naming_context.name, null), "oke-cluster")
  freeform_tags   = coalesce(var.cluster_freeform_tags, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                            = "../upstream/terraform-oci-oke/modules/cluster"
  count                             = module.label.enabled ? 1 : 0
  compartment_id                    = var.compartment_id
  state_id                          = var.state_id
  cluster_kms_key_id                = var.cluster_kms_key_id
  cluster_name                      = module.label.id
  cluster_type                      = var.cluster_type
  cni_type                          = var.cni_type
  ip_families                       = var.ip_families
  control_plane_is_public           = var.control_plane_is_public
  control_plane_nsg_ids             = var.control_plane_nsg_ids
  assign_public_ip_to_control_plane = var.assign_public_ip_to_control_plane
  control_plane_subnet_id           = var.control_plane_subnet_id
  image_signing_keys                = var.image_signing_keys
  kubernetes_version                = var.kubernetes_version
  pods_cidr                         = var.pods_cidr
  service_lb_subnet_id              = var.service_lb_subnet_id
  services_cidr                     = var.services_cidr
  tag_namespace                     = var.tag_namespace
  use_defined_tags                  = var.use_defined_tags
  use_signed_images                 = var.use_signed_images
  vcn_id                            = var.vcn_id
  backend_nsg_ids                   = var.backend_nsg_ids
  cluster_defined_tags              = var.cluster_defined_tags
  cluster_freeform_tags             = module.label.tags
  persistent_volume_defined_tags    = var.persistent_volume_defined_tags
  persistent_volume_freeform_tags   = var.persistent_volume_freeform_tags
  service_lb_defined_tags           = var.service_lb_defined_tags
  service_lb_freeform_tags          = var.service_lb_freeform_tags
  oidc_discovery_enabled            = var.oidc_discovery_enabled
  oidc_token_auth_enabled           = var.oidc_token_auth_enabled
  oidc_token_authentication_config  = var.oidc_token_authentication_config
}
