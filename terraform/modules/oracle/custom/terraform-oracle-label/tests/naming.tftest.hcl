run "context_and_native_tags" {
  command = plan
  variables {
    name          = "apps"
    context       = { namespace = "example", environment = "dev", attributes = ["lhr"], tenant = "team01" }
    freeform_tags = { Owner = "Platform" }
  }
  assert {
    condition     = output.id == "example-apps-lhr-dev" && output.tags.Owner == "Platform"
    error_message = "Names must use the common context while native tag keys and values stay literal."
  }
}

run "long_name" {
  command = plan
  variables {
    name    = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    context = { namespace = "example", environment = "production" }
  }
  assert {
    condition     = length(output.id) <= 63
    error_message = "Long names must respect the resource name limit."
  }
}

run "distinct_long_name" {
  command = plan
  variables {
    name    = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab"
    context = { namespace = "example", environment = "production" }
  }
  assert {
    condition     = output.id != run.long_name.id && length(output.id) <= 63
    error_message = "Truncation must distinguish long names with a common prefix."
  }
}

run "context_limit" {
  command = plan
  variables {
    name    = "long-component-name"
    context = { namespace = "example", environment = "dev", id_length_limit = 12 }
  }
  assert {
    condition     = length(output.id) <= 12
    error_message = "A narrower context limit must be honored."
  }
}

run "reject_excess_freeform_tags" {
  command = plan
  variables {
    name = "apps"
    freeform_tags = {
      a = "a", b = "b", c = "c", d = "d", e = "e", f = "f"
      g = "g", h = "h", i = "i", j = "j", k = "k"
    }
  }
  expect_failures = [output.tags]
}

run "disabled" {
  command = plan
  variables {
    name    = "apps"
    context = { enabled = false }
  }
  assert {
    condition     = !output.enabled
    error_message = "The naming adapter must retain disabled context."
  }
}
