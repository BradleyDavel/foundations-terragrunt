include "root" {
  path = find_in_parent_folders("root.hcl", "root.hcl")
}

include "envcommon" {
  path   = "${dirname(find_in_parent_folders("root.hcl", "root.hcl"))}/_envcommon/network/api-gateway.hcl"
  expose = true
}

terraform {
  source = include.envcommon.locals.base_source_url
}

inputs = {}
