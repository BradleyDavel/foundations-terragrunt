module "this" {
  source              = "cloudposse/label/null"
  version             = "0.25.0"
  context             = var.context
  name                = var.name
  delimiter           = "-"
  regex_replace_chars = "/[^a-zA-Z0-9-]/"
  id_length_limit     = 0
  label_key_case      = "lower"
  label_value_case    = "lower"
  label_order = distinct(concat(
    coalescelist(var.context.label_order, ["namespace", "name", "attributes", "environment"]),
    var.include_tenant ? ["tenant"] : []
  ))
}

locals {
  max_length  = var.context.id_length_limit == null || var.context.id_length_limit == 0 ? var.id_length_limit : min(var.context.id_length_limit, var.id_length_limit)
  base_id     = trim(lower(module.this.id), "-")
  prefixed_id = can(regex("^[a-z]", local.base_id)) ? local.base_id : "gcp-${local.base_id}"
  # Retain a stable digest when shortening, so similar long names remain distinct.
  digest_length = min(5, local.max_length - 2)
  id            = length(local.prefixed_id) <= local.max_length ? local.prefixed_id : "${trim(substr(local.prefixed_id, 0, local.max_length - local.digest_length - 1), "-")}-${substr(sha256(local.prefixed_id), 0, local.digest_length)}"
  generated_labels = {
    for key, value in module.this.tags :
    substr(can(regex("^[a-z]", lower(key))) ? replace(lower(key), "/[^a-z0-9_-]/", "_") : "l-${replace(lower(key), "/[^a-z0-9_-]/", "_")}", 0, 63)
    => substr(replace(lower(value), "/[^a-z0-9_-]/", "_"), 0, 63)
  }
  labels = merge(local.generated_labels, var.labels)
}
