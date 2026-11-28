locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/custom/terraform-aws-interconnect"
}

inputs = {
  name           = "interconnect"
  attach_point   = { direct_connect_gateway = "<direct-connect-gateway-id>" }
  activation_key = "<peer-activation-key>"

  # To initiate from AWS, remove activation_key and supply all three initiation inputs.
  # environment_id = "<partner-environment-id>"
  # bandwidth = "500Mbps"
  # remote_account_id = "<remote-cloud-account-id>"
  # description = null
  # Cloud Posse context inputs are inherited from root.hcl.
}
