locals {
  base_source_url = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ecs-alb-service-task"
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}

inputs = {
  name             = "application"
  ecs_cluster_arn  = "<ecs-cluster-arn>"
  vpc_id           = dependency.vpc.outputs.vpc_id
  subnet_ids       = sort(values(dependency.vpc.outputs.private_az_subnet_ids))
  launch_type      = "FARGATE"
  network_mode     = "awsvpc"
  assign_public_ip = false

  container_definition_json = jsonencode([
    {
      name         = "application"
      image        = "<container-image>"
      essential    = true
      portMappings = [{ containerPort = 8080, protocol = "tcp" }]
    }
  ])

  container_port                     = 8080
  task_cpu                           = 256
  task_memory                        = 512
  desired_count                      = 1
  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200
  circuit_breaker_deployment_enabled = true
  circuit_breaker_rollback_enabled   = true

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
  # ecs_load_balancers = []
  # security_group_enabled = true
  # security_group_description = "Allow ALL egress from ECS service"
  # enable_all_egress_rule = true
  # enable_icmp_rule = false
  # use_alb_security_group = false
  # alb_security_group = ""
  # use_nlb_cidr_blocks = false
  # nlb_container_port = 80
  # nlb_cidr_blocks = []
  # security_group_ids = []
  # platform_version = "LATEST"
  # scheduling_strategy = "REPLICA"
  # ordered_placement_strategy = []
  # task_placement_constraints = []
  # service_placement_constraints = []
  # task_exec_role_arn = []
  # task_exec_policy_arns = []
  # task_exec_policy_arns_map = {}
  # task_role_arn = []
  # task_policy_arns = []
  # task_policy_arns_map = {}
  # service_role_arn = null
  # deployment_controller_type = "ECS"
  # availability_zone_rebalancing = "DISABLED"
  # health_check_grace_period_seconds = 0
  # runtime_platform = []
  # efs_volumes = []
  # bind_mount_volumes = []
  # docker_volumes = []
  # fsx_volumes = []
  # proxy_configuration = null
  # ignore_changes_task_definition = true
  # ignore_changes_desired_count = false
  # propagate_tags = null
  # enable_ecs_managed_tags = false
  # capacity_provider_strategies = []
  # service_registries = []
  # service_connect_configurations = []
  # deployment_configuration = null
  # permissions_boundary = ""
  # use_old_arn = false
  # wait_for_steady_state = false
  # task_definition = []
  # force_new_deployment = false
  # redeploy_on_apply = false
  # exec_enabled = false
  # ephemeral_storage_size = 0
  # role_tags_enabled = true
  # ecs_service_enabled = true
  # ipc_mode = null
  # pid_mode = null
  # track_latest = false
  # enable_fault_injection = false
}
