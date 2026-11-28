variables {
  name            = "API"
  id_length_limit = 63
  context = {
    namespace   = "Product"
    environment = "Dev"
    attributes  = ["UK"]
    tags        = { owner = "platform" }
  }
}

run "shared_convention" {
  command = plan
  assert {
    condition     = output.id == "product-api-uk-dev" && output.tags.namespace == "product" && output.tags.owner == "platform"
    error_message = "Names and tags must follow the shared context."
  }
}

run "storage_constraints" {
  command = plan
  variables {
    name            = "Long_Application_Storage"
    id_length_limit = 24
    delimiter       = ""
    include_tenant  = true
    tags            = { BusinessOwner = "Operations" }
    context = {
      namespace       = "LongProductName"
      environment     = "Dev"
      attributes      = ["UK"]
      tenant          = "subscription-a"
      id_length_limit = 100
    }
  }
  assert {
    condition     = can(regex("^[a-z0-9]{3,24}$", output.id)) && length(output.id) == 24 && output.tags.BusinessOwner == "Operations"
    error_message = "Storage names must respect the resource cap and retain custom tags."
  }
}

run "subscription_discriminator" {
  command = plan
  variables {
    name            = "Long_Application_Storage"
    id_length_limit = 24
    delimiter       = ""
    include_tenant  = true
    context = {
      namespace       = "LongProductName"
      environment     = "Dev"
      attributes      = ["UK"]
      tenant          = "subscription-b"
      id_length_limit = 100
    }
  }
  assert {
    condition     = output.id != run.storage_constraints.id
    error_message = "The subscription discriminator must survive hash-based shortening."
  }
}

run "name_from_context" {
  command = plan
  variables {
    name = null
    context = {
      namespace   = "Product"
      environment = "Dev"
      attributes  = ["UK"]
      name        = "Application"
    }
  }
  assert {
    condition     = output.id == "product-application-uk-dev"
    error_message = "A context-only component name must be supported."
  }
}

run "shorter_context_limit" {
  command = plan
  variables {
    context = {
      namespace       = "LongProductName"
      environment     = "Dev"
      id_length_limit = 12
    }
  }
  assert {
    condition     = length(output.id) == 12
    error_message = "A tighter context limit must be honoured."
  }
}

run "disabled_context" {
  command = plan
  variables { context = { enabled = false } }
  assert {
    condition     = !output.enabled && output.id == "" && length(output.tags) == 0
    error_message = "A disabled context must disable naming and resource callers."
  }
}
