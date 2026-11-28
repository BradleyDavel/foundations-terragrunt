locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ecs-cluster"
}

inputs = {
  name                       = "ecs-cluster"
  capacity_providers_fargate = true

  # Optional inputs retain module defaults; root.hcl supplies the Cloud Posse context.
  # context = {"enabled": true, "namespace": null, "tenant": null, "environment": null, "stage": null, "name": null, "delimiter": null, "attributes": [], "tags": {}, "additional_tag_map": {}, "regex_replace_chars": null, "label_order": [], "id_length_limit": null, "label_key_case": null, "label_value_case": null, "descriptor_formats": {}, "labels_as_tags": ["unset"]}
  # enabled = null
  # namespace = null
  # tenant = null
  # environment = null
  # stage = null
  # delimiter = null
  # attributes = []
  # labels_as_tags = ["default"]
  # tags = {}
  # additional_tag_map = {}
  # label_order = null
  # regex_replace_chars = null
  # id_length_limit = null
  # label_key_case = null
  # label_value_case = null
  # descriptor_formats = {}
  # container_insights_mode = "enabled"
  # kms_key_id = null
  # logging = "DEFAULT"
  # log_configuration = null
  # capacity_providers_fargate_spot = false
  # capacity_providers_ec2 = {}
  # external_ec2_capacity_providers = {}
  # default_capacity_strategy = {base = {provider = "FARGATE", value = 1}, weights = {}}
  # service_discovery_namespace_arn = null
}
