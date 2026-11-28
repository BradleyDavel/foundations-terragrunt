module "this" {
  source              = "cloudposse/label/null"
  version             = "0.25.0"
  context             = var.context
  name                = var.name
  tags                = var.tags
  delimiter           = var.delimiter
  regex_replace_chars = var.delimiter == "" ? "/[^a-zA-Z0-9]/" : "/[^a-zA-Z0-9-]/"
  id_length_limit     = var.context.id_length_limit == null || var.context.id_length_limit == 0 ? var.id_length_limit : min(var.context.id_length_limit, var.id_length_limit)
  label_key_case      = coalesce(var.context.label_key_case, "lower")
  label_value_case    = "lower"
  label_order = distinct(concat(
    coalescelist(var.context.label_order, ["namespace", "name", "attributes", "environment"]),
    var.include_tenant ? ["tenant"] : []
  ))
}
