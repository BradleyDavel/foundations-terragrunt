# ===========================================
# VPC Configuration
# ===========================================

variable "vpc_cidr_block" {
  type        = string
  description = "The IPv4 CIDR block for the VPC"
}

variable "internet_gateway_enabled" {
  type        = bool
  description = "A boolean flag to enable/disable Internet Gateway creation"
  default     = false
}

variable "s3_gateway_endpoint_enabled" {
  description = "Enable VPC Gateway Endpoint for Amazon S3"
  type        = bool
  default     = false
}

variable "dynamodb_gateway_endpoint_enabled" {
  description = "Enable VPC Gateway Endpoint for Amazon DynamoDB"
  type        = bool
  default     = false
}

# ===========================================
# Subnet Configuration
# ===========================================

variable "subnet_azs" {
  type        = list(string)
  description = "List of Availability Zones where subnets will be created"
}

variable "public_subnets_cidr_block" {
  type        = string
  description = "CIDR block for public subnets"
  default     = ""
}

variable "private_subnets_cidr_block" {
  type        = string
  description = "CIDR block for private subnets"
  default     = ""
  validation {
    condition = (
      var.enforce_private_egress_guard == false
      || var.private_subnets_cidr_block == ""
      || var.public_nat_gateway_enabled
      || ((var.create_tgw_attachment || var.transit_gateway_enabled) && length(var.private_tgw_routes_cidr_blocks) > 0)
    )
    error_message = "Private subnets require egress: enable NAT in public subnets or configure TGW with private_tgw_routes_cidr_blocks when enforce_private_egress_guard is true."
  }
}

variable "isolated_subnets_cidr_block" {
  type        = string
  description = "CIDR block for isolated subnets"
  default     = ""
}

variable "tgw_subnets_cidr_block" {
  type        = string
  description = "CIDR block for Transit Gateway subnets"
  default     = ""
  validation {
    condition     = (var.transit_gateway_enabled || var.create_tgw_attachment) == false || trimspace(var.tgw_subnets_cidr_block) != ""
    error_message = "tgw_subnets_cidr_block must be set (non-empty) when transit gateway is enabled."
  }
}

variable "semi_isolated_routed_subnets" {
  type        = list(string)
  default     = []
  description = "List of CIDR Blocks that will be added to the isolated subnet route tables"
}

variable "public_tgw_routes_cidr_blocks" {
  type        = list(string)
  default     = []
  description = "Explicit destination prefixes routed from public subnets through the first transit gateway."
}

variable "private_tgw_routes_cidr_blocks" {
  type        = list(string)
  default     = []
  description = "List of CIDR Blocks to route from private subnets to the Transit Gateway"
}

# ===========================================
# NAT Gateway Configuration
# ===========================================

variable "public_nat_gateway_enabled" {
  type        = bool
  description = "Enable NAT Gateway in public subnets"
  default     = false
  validation {
    error_message = "When enabling NAT in public subnets, you must also enable the Internet Gateway."
    condition     = var.public_nat_gateway_enabled == false || var.internet_gateway_enabled == true
  }
}

# ===========================================
# Transit Gateway Configuration
# ===========================================

variable "transit_gateway_enabled" {
  type        = bool
  description = "Enable Transit Gateway integration"
  default     = false
}

variable "create_tgw_attachment" {
  type        = bool
  description = "Create Transit Gateway VPC attachment"
  default     = false
}

variable "transit_gateway_id" {
  type        = string
  description = "ID of the Transit Gateway to attach to"
  default     = null
  validation {
    error_message = "transit_gateway_id must be set when transit gateway is enabled or when create_tgw_attachment is true."
    condition     = (var.transit_gateway_enabled || var.create_tgw_attachment) == false || (var.transit_gateway_id != null && trimspace(var.transit_gateway_id) != "")
  }
}

variable "use_default_route_tgw_rtb" {
  type        = bool
  description = "Whether to use default tgw route table for the attachment"
  default     = false
}

# ===========================================
# Transit Gateway VPC Attachment Configuration
# ===========================================

variable "tgw_vpc_attachment_appliance_mode_support" {
  type        = string
  default     = "disable"
  description = "Whether Appliance Mode support is enabled. If enabled, a traffic flow between a source and destination uses the same Availability Zone for the VPC attachment for the lifetime of that flow. Valid values: `disable`, `enable`"
  validation {
    error_message = "Valid values are `disable` or `enable`."
    condition     = contains(["disable", "enable"], var.tgw_vpc_attachment_appliance_mode_support)
  }
}

variable "tgw_vpc_attachment_dns_support" {
  type        = string
  default     = "enable"
  description = "Whether DNS support is enabled for the VPC attachment. Valid values: `disable`, `enable`. Default value: `enable`"
  validation {
    error_message = "Valid values are `disable` or `enable`."
    condition     = contains(["disable", "enable"], var.tgw_vpc_attachment_dns_support)
  }
}

variable "tgw_vpc_attachment_ipv6_support" {
  type        = string
  default     = "disable"
  description = "Whether IPv6 support is enabled for the VPC attachment. Valid values: `disable`, `enable`. Default value: `disable`"
  validation {
    error_message = "Valid values are `disable` or `enable`."
    condition     = contains(["disable", "enable"], var.tgw_vpc_attachment_ipv6_support)
  }
}

# ===========================================
# Network ACL Configuration
# ===========================================

variable "strict_nacl_defaults" {
  type        = bool
  default     = false
  description = "Use stricter default NACL rules (public allows 80/443/ephemeral, private allows VPC-only ingress, all egress)"
}

variable "public_subnets_network_acl_ingress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for public subnet ingress traffic"
}

variable "public_subnets_network_acl_egress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for public subnet egress traffic"
}

variable "private_subnets_network_acl_ingress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for private subnet ingress traffic"
}

variable "private_subnets_network_acl_egress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for private subnet egress traffic"
}

variable "tgw_subnets_network_acl_ingress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for Transit Gateway subnet ingress traffic"
}

variable "tgw_subnets_network_acl_egress" {
  type        = list(map(string))
  default     = []
  description = "Network ACL rules for Transit Gateway subnet egress traffic"
}

# ===========================================
# Route 53 Configuration
# ===========================================

variable "private_zone_name" {
  type        = string
  default     = ""
  nullable    = true
  description = "Name of the private hosted zone to create for the VPC"
}

variable "resolver_rule_ids" {
  type        = set(string)
  default     = []
  description = "List of Route 53 Resolver rule IDs to associate with the VPC"
}

# ===========================================
# Subnet Tags Configuration
# ===========================================

variable "public_subnet_tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags for public subnets"
}

variable "private_subnet_tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags for private subnets"
}

variable "eks_subnet_discovery_tags_enabled" {
  type        = bool
  default     = false
  description = "Tag the public and private subnets so the AWS Load Balancer Controller and Karpenter in any EKS cluster in this VPC can discover them"
}

# ===========================================
# Default Security and Networking
# ===========================================

variable "enforce_private_egress_guard" {
  type        = bool
  default     = false
  description = "When true and private subnets exist, enforce that NAT or TGW routes are configured for private egress."
}

variable "default_security_group_deny_all" {
  type        = bool
  default     = false
  description = <<-EOT
    When `true`, manage the default security group and remove all rules, disabling all ingress and egress.
    When `false`, do not manage the default security group, allowing it to be managed by another component.
    EOT
}

variable "default_route_table_no_routes" {
  type        = bool
  default     = true
  description = <<-EOT
    When `true`, manage the default route table and remove all routes, disabling all ingress and egress.
    When `false`, do not manage the default route table, allowing it to be managed by another component.
    Conflicts with Terraform resource `aws_main_route_table_association`.
    EOT
}

variable "default_network_acl_deny_all" {
  type        = bool
  default     = true
  description = <<-EOT
    When `true`, manage the default network ACL and remove all rules, disabling all ingress and egress.
    When `false`, do not manage the default networking ACL, allowing it to be managed by another component.
    EOT
}

# ===========================================
# VPC Flow Logs Configuration
# ===========================================

variable "enable_flow_log" {
  description = "Whether or not to enable VPC Flow Logs"
  type        = bool
  default     = false
}

#
# Additional interface endpoints (PrivateLink)
#

variable "ssm_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for SSM"
  type        = bool
  default     = false
}

variable "ec2messages_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for EC2 Messages"
  type        = bool
  default     = false
}

variable "ssmmessages_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for SSM Messages"
  type        = bool
  default     = false
}

variable "ecr_api_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for ECR API"
  type        = bool
  default     = false
}

variable "ecr_dkr_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for ECR DKR"
  type        = bool
  default     = false
}

variable "cloudwatch_logs_endpoint_enabled" {
  description = "Create Interface VPC Endpoint for CloudWatch Logs"
  type        = bool
  default     = false
}

variable "interface_endpoints_private_dns_enabled" {
  description = "Enable Private DNS for interface endpoints"
  type        = bool
  default     = true
}

variable "interface_endpoint_security_group_id" {
  description = "Optional existing security group ID to attach to interface endpoints; if empty, one will be created"
  type        = string
  default     = ""
}

variable "interface_endpoint_allowed_cidrs" {
  description = "Optional list of CIDR blocks allowed to access interface endpoints security group; defaults to VPC CIDR if empty"
  type        = list(string)
  default     = []
}

variable "flow_log_traffic_type" {
  description = "The type of traffic to capture. Valid values: ACCEPT, REJECT, ALL"
  type        = string
  default     = "ALL"
  validation {
    error_message = "Valid values are ACCEPT, REJECT, ALL."
    condition     = contains(["ACCEPT", "REJECT", "ALL"], var.flow_log_traffic_type)
  }
}

variable "flow_log_max_aggregation_interval" {
  description = "The maximum interval of time during which a flow of packets is captured and aggregated into a flow log record. Valid Values: `60` or `600` seconds"
  type        = number
  default     = 600
  validation {
    error_message = "Valid values are 60 or 600 seconds."
    condition     = contains([60, 600], var.flow_log_max_aggregation_interval)
  }
}

variable "flow_log_cloudwatch_log_group_retention" {
  description = "Specifies the number of days you want to retain log events in the specified log group for VPC flow logs"
  type        = number
  default     = 90
  validation {
    error_message = "Retention must be a valid CloudWatch Logs retention value."
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 3653], var.flow_log_cloudwatch_log_group_retention)
  }
}

variable "transit_gateway_enabled_2" {
  type    = bool
  default = false
}

variable "create_tgw_attachment_2" {
  type    = bool
  default = false
}

variable "transit_gateway_id_2" {
  type    = string
  default = null

  validation {
    condition     = !(var.create_tgw_attachment_2 || var.transit_gateway_enabled_2) || var.transit_gateway_id_2 != null
    error_message = "transit_gateway_id_2 must be set when second transit gateway is enabled or when create_tgw_attachment_2 is true."
  }
}

variable "private_tgw_routes_cidr_blocks_2" {
  type    = list(string)
  default = []
}

variable "semi_isolated_routed_subnets_2" {
  type    = list(string)
  default = []
}

variable "use_default_route_tgw_rtb_2" {
  type    = bool
  default = true
}

variable "tgw_vpc_attachment_appliance_mode_support_2" {
  type    = string
  default = "disable"
}

variable "tgw_vpc_attachment_dns_support_2" {
  type    = string
  default = "enable"
}

variable "tgw_vpc_attachment_ipv6_support_2" {
  type    = string
  default = "disable"
}
