mock_provider "aws" {}

variables {
  namespace    = "example"
  environment  = "shared"
  name         = "interconnect"
  attach_point = { direct_connect_gateway = "12345678-1234-1234-1234-123456789012" }
}

run "initiate_from_aws" {
  command = plan
  variables {
    environment_id    = "example-partner-environment"
    bandwidth         = "500Mbps"
    remote_account_id = "123456789012"
  }
  assert {
    condition     = jsondecode(aws_cloudformation_stack.this[0].template_body).Resources.Connection.Type == "AWS::Interconnect::Connection"
    error_message = "The module must provision AWS Interconnect."
  }
  assert {
    condition     = jsondecode(aws_cloudformation_stack.this[0].template_body).Resources.Connection.Properties.RemoteAccount.Identifier == "123456789012" && !contains(keys(jsondecode(aws_cloudformation_stack.this[0].template_body).Resources.Connection.Properties), "ActivationKey")
    error_message = "An AWS-initiated request must include the remote account and omit ActivationKey."
  }
}

run "accept_peer_request" {
  command = plan
  variables { activation_key = "example-activation-key" }
  assert {
    condition     = jsondecode(aws_cloudformation_stack.this[0].template_body).Parameters.ActivationKey.NoEcho && jsondecode(aws_cloudformation_stack.this[0].template_body).Resources.Connection.Properties.ActivationKey.Ref == "ActivationKey"
    error_message = "The key must use a NoEcho parameter rather than being embedded in the template."
  }
  assert {
    condition     = !strcontains(aws_cloudformation_stack.this[0].template_body, "example-activation-key") && !contains(keys(jsondecode(aws_cloudformation_stack.this[0].template_body).Resources.Connection.Properties), "EnvironmentId")
    error_message = "Peer acceptance must omit initiation fields and keep the key out of the template."
  }
}

run "reject_mixed_request_modes" {
  command = plan
  variables {
    activation_key = "example-activation-key"
    environment_id = "example-partner-environment"
  }
  expect_failures = [aws_cloudformation_stack.this]
}

run "disabled" {
  command = plan
  variables { enabled = false }
  assert {
    condition     = length(aws_cloudformation_stack.this) == 0 && output.arn == null
    error_message = "Disabled context must not create an Interconnect stack."
  }
}
