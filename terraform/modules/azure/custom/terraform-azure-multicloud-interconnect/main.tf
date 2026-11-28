# Native Multicloud SKU and activation fields: Microsoft.Network/expressRouteCircuits@2025-09-01.
module "label" {
  source          = "../terraform-azure-label"
  context         = var.context
  name            = var.name
  tags            = var.tags
  id_length_limit = 80
  include_tenant  = false
}

resource "azapi_resource" "this" {
  count     = module.label.enabled ? 1 : 0
  type      = "Microsoft.Network/expressRouteCircuits@2025-09-01"
  name      = module.label.id
  parent_id = var.parent_id
  location  = var.location
  tags      = module.label.tags
  body = {
    sku = {
      name   = "MultiCloud_MeteredData"
      tier   = "MultiCloud"
      family = "MeteredData"
    }
    properties = merge({
      serviceProviderProperties = {
        serviceProviderName = var.service_provider_name
        peeringLocation     = var.peering_location
        bandwidthInMbps     = var.bandwidth_in_mbps
      }
      }, {
      for key, value in {
        partnerAccountId = var.partner_account_id
        activationKey    = var.activation_key
      } : key => value if value != null
    })
  }
  response_export_values = ["properties.activationKey", "properties.peerings", "properties.provisioningState"]
  # The published Multicloud API is newer than AzAPI's embedded resource schema.
  schema_validation_enabled = false

  lifecycle {
    precondition {
      condition     = (var.partner_account_id != null) != (var.activation_key != null)
      error_message = "Supply partner_account_id to initiate in Azure, or activation_key to accept a peer request, but not both."
    }
  }
}
