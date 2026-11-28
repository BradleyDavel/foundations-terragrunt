locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-alb"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}


inputs = {
  # Required
  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = dependency.vpc.outputs.public_subnet_ids

  # Naming
  load_balancer_name            = "alb"
  load_balancer_name_max_length = 32

  # Target group algorithm/anomaly mitigation
  load_balancing_algorithm_type     = "round_robin"
  load_balancing_anomaly_mitigation = "off"

  # Optional / Common
  security_group_ids = []
  internal           = false

  # HTTP
  http_port     = 80
  http_enabled  = false
  http_redirect = false

  http_ingress_cidr_blocks        = []
  http_ingress_prefix_list_ids    = []
  http_ingress_security_group_ids = []

  # HTTPS
  certificate_arn = ""
  https_port      = 443
  https_enabled   = true

  https_ingress_cidr_blocks        = ["0.0.0.0/0", "::/0"]
  https_ingress_prefix_list_ids    = []
  https_ingress_security_group_ids = []
  https_ssl_policy                 = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  additional_certs                 = []

  # Access logs
  access_logs_prefix                      = ""
  access_logs_enabled                     = true
  allow_ssl_requests_only                 = true
  access_logs_s3_bucket_id                = null
  alb_access_logs_s3_bucket_force_destroy = false

  # ALB behavior
  cross_zone_load_balancing_enabled = true
  http2_enabled                     = true
  idle_timeout                      = 60
  ip_address_type                   = "ipv4"
  deletion_protection_enabled       = false
  drop_invalid_header_fields        = false
  preserve_host_header              = false
  xff_header_processing_mode        = "append"
  client_keep_alive                 = 3600
  reserved_capacity_units           = null
  enable_waf_fail_open              = false

  # Target group defaults
  default_target_group_enabled  = true
  target_group_port             = 80
  target_group_protocol         = "HTTP"
  target_group_protocol_version = "HTTP1"
  target_group_name             = ""
  target_group_name_max_length  = 32
  target_group_target_type      = "ip"
  target_group_additional_tags  = {}

  deregistration_delay = 15
  slow_start           = null

  # Health checks
  health_check_path                = "/"
  health_check_port                = "traffic-port"
  health_check_protocol            = null
  health_check_timeout             = 10
  health_check_healthy_threshold   = 2
  health_check_unhealthy_threshold = 2
  health_check_interval            = 15
  health_check_matcher             = "200-399"

  # Listener default actions (optional)
  listener_http_fixed_response  = null
  listener_https_fixed_response = null
  listener_https_redirect       = null

  # S3 lifecycle rules for logging bucket (optional)
  lifecycle_configuration_rules = []

  # Target group stickiness (optional)
  stickiness = null

  # Security group
  security_group_enabled = true

  # Tags on listeners
  listener_additional_tags = {}

}

