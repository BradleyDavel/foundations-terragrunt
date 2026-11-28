run "context_and_native_labels" {
  command = plan
  variables {
    name = "Redis"
    context = {
      namespace   = "Example"
      environment = "Dev"
      attributes  = ["UK South"]
      tags        = { "Cost Center" = "Platform Team" }
    }
    labels = { environment = "qa", owner = "platform" }
  }
  assert {
    condition     = output.id == "example-redis-uksouth-dev"
    error_message = "Names must consistently combine and lowercase the naming context."
  }
  assert {
    condition     = output.labels.cost_center == "platform_team" && output.labels.environment == "qa" && output.labels.owner == "platform"
    error_message = "Generated labels must use GCP syntax; native labels must take precedence."
  }
}

run "numeric_name" {
  command = plan
  variables {
    name = "123 456"
  }
  assert {
    condition     = output.id == "gcp-123456"
    error_message = "A generated GCP identifier must begin with a letter."
  }
}

run "first_long_name" {
  command = plan
  variables {
    name            = "a-very-long-component-name-with-a-common-prefix-alpha"
    id_length_limit = 24
  }
  assert {
    condition     = length(output.id) == 24 && can(regex("^[a-z][a-z0-9-]*[a-z0-9]$", output.id))
    error_message = "Shortened names must obey the resource name limit and syntax."
  }
}

run "second_long_name" {
  command = plan
  variables {
    name            = "a-very-long-component-name-with-a-common-prefix-beta"
    id_length_limit = 24
  }
  assert {
    condition     = output.id != run.first_long_name.id
    error_message = "Shortening must retain a digest of the full name to distinguish common prefixes."
  }
}

run "minimum_context_limit" {
  command = plan
  variables {
    name    = "long-component"
    context = { id_length_limit = 6 }
  }
  assert {
    condition     = length(output.id) == 6 && can(regex("^[a-z][a-z0-9-]*[a-z0-9]$", output.id))
    error_message = "The minimum context limit must still produce a valid identifier."
  }
}

run "disabled" {
  command = plan
  variables {
    name    = "example"
    context = { enabled = false }
  }
  assert {
    condition     = output.id == null && !output.enabled
    error_message = "Disabled naming must return no resource identifier."
  }
}
