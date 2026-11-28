module "label" {
  source          = "../terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(try(var.naming_context.name, null), var.name)
  labels          = var.labels
  id_length_limit = 63
  include_tenant  = false
}

# Partner Cross-Cloud Interconnect transport interoperates with AWS Interconnect - multicloud.
resource "google_network_connectivity_transport" "this" {
  provider                = google-beta
  count                   = module.label.enabled ? 1 : 0
  project                 = var.project_id
  region                  = var.region
  name                    = module.label.id
  remote_profile          = var.remote_profile
  remote_account_id       = var.remote_account_id
  network                 = var.network
  hub                     = var.hub
  psc_routing_enabled     = var.psc_routing_enabled
  auto_accept             = var.auto_accept
  bandwidth               = var.bandwidth
  advertised_routes       = var.advertised_routes
  provided_activation_key = var.provided_activation_key
  description             = var.description
  stack_type              = var.stack_type
  deletion_policy         = var.deletion_policy
  labels                  = module.label.labels

  lifecycle {
    precondition {
      condition     = (var.network != null) != (var.hub != null)
      error_message = "Supply exactly one network for VPC peering or hub for Network Connectivity Center connectivity."
    }
  }
}
