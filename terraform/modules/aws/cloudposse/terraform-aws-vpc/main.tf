# Multi-AZ VPC with public, private, isolated and TGW subnets, plus optional NAT and private DNS.
# NAT gateways use public subnets; TGW attachments require transit_gateway_id.
# Setting private_zone_name creates a private hosted zone for this VPC.

locals {
  default_network_acl = [
    {
      rule_no    = 100
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
      icmp_code  = 0
      icmp_type  = 0
    },
  ]

  combined_semi_isolated_routed_subnets = distinct(concat(
    var.semi_isolated_routed_subnets,
    var.semi_isolated_routed_subnets_2
  ))

  base_isolated_acls = [
    {
      "action" : "allow",
      "cidr_block" : var.isolated_subnets_cidr_block,
      "from_port" : 0,
      "protocol" : "-1",
      "rule_no" : 10,
      "to_port" : 0
    },
    {
      "action" : "allow",
      "cidr_block" : var.private_subnets_cidr_block,
      "from_port" : 0,
      "protocol" : "-1",
      "rule_no" : 20,
      "to_port" : 0
    }
  ]

  isolated_acls = length(local.combined_semi_isolated_routed_subnets) > 0 ? (
    concat(local.base_isolated_acls, (
      [for idx, cidr in local.combined_semi_isolated_routed_subnets :
        {
          "action" : "allow",
          "cidr_block" : cidr,
          "from_port" : 0,
          "protocol" : "-1",
          "rule_no" : (20 + (10 * (idx + 1))),
          "to_port" : 0
      }])
  )) : local.base_isolated_acls

  tgw_enabled_effective        = var.create_tgw_attachment || var.transit_gateway_enabled
  second_tgw_enabled_effective = var.create_tgw_attachment_2 || var.transit_gateway_enabled_2
  interface_ep_enabled         = var.ssm_endpoint_enabled || var.ec2messages_endpoint_enabled || var.ssmmessages_endpoint_enabled || var.ecr_api_endpoint_enabled || var.ecr_dkr_endpoint_enabled || var.cloudwatch_logs_endpoint_enabled

  public_nacl_ingress_strict = [
    {
      rule_no    = 100
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 80
      to_port    = 80
      protocol   = "6"
    },
    {
      rule_no    = 110
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 443
      to_port    = 443
      protocol   = "6"
    },
    {
      rule_no    = 120
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 1024
      to_port    = 65535
      protocol   = "6"
    }
  ]

  public_nacl_egress_strict = [
    {
      rule_no    = 100
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
    }
  ]

  private_nacl_ingress_strict = [
    {
      rule_no    = 100
      action     = "allow"
      cidr_block = var.vpc_cidr_block
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
    }
  ]

  private_nacl_egress_strict = [
    {
      rule_no    = 100
      action     = "allow"
      cidr_block = "0.0.0.0/0"
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
    }
  ]

  # Use the VPC ID for Karpenter discovery to distinguish VPCs across accounts and regions.
  # The Load Balancer Controller uses the fixed kubernetes.io/role/* subnet tags.
  karpenter_subnet_discovery_tags = var.eks_subnet_discovery_tags_enabled ? {
    "karpenter.sh/discovery" = module.vpc_base.vpc_id
  } : {}

  public_subnet_tags = merge(
    var.public_subnet_tags,
    var.eks_subnet_discovery_tags_enabled ? { "kubernetes.io/role/elb" = "1" } : {}
  )

  private_subnet_tags = merge(
    var.private_subnet_tags,
    var.eks_subnet_discovery_tags_enabled ? { "kubernetes.io/role/internal-elb" = "1" } : {},
    local.karpenter_subnet_discovery_tags
  )
}

#tfsec:ignore:aws-ec2-require-vpc-flow-logs-for-all-vpcs
module "vpc_base" {
  source                           = "cloudposse/vpc/aws"
  version                          = "3.0.0"
  name                             = module.this.id_full
  ipv4_primary_cidr_block          = var.vpc_cidr_block
  assign_generated_ipv6_cidr_block = false
  internet_gateway_enabled         = false
  default_network_acl_deny_all     = var.default_network_acl_deny_all
  default_security_group_deny_all  = var.default_security_group_deny_all
  default_route_table_no_routes    = var.default_route_table_no_routes
  context                          = module.this.context

  tags = merge(
    module.this.tags,
    {
      Name = module.this.id_full
    }
  )
}

resource "aws_internet_gateway" "default" {
  count  = var.internet_gateway_enabled ? 1 : 0
  vpc_id = module.vpc_base.vpc_id

  tags = merge(
    module.this.tags,
    {
      name = join(module.this.delimiter, [module.this.namespace, module.this.environment, module.this.stage, "igw"])
    }
  )
}

module "public_subnets" {
  count                      = var.public_subnets_cidr_block == "" ? 0 : 1
  source                     = "./modules/aws-multi-az-subnets"
  name                       = "subnet"
  max_subnets                = length(var.subnet_azs)
  availability_zones         = var.subnet_azs
  vpc_id                     = module.vpc_base.vpc_id
  cidr_block                 = var.public_subnets_cidr_block
  type                       = "public"
  igw_id                     = one(aws_internet_gateway.default[*].id)
  nat_gateway_enabled        = var.public_nat_gateway_enabled
  public_network_acl_ingress = length(var.public_subnets_network_acl_ingress) > 0 ? var.public_subnets_network_acl_ingress : (var.strict_nacl_defaults ? local.public_nacl_ingress_strict : local.default_network_acl)
  public_network_acl_egress  = length(var.public_subnets_network_acl_egress) > 0 ? var.public_subnets_network_acl_egress : (var.strict_nacl_defaults ? local.public_nacl_egress_strict : local.default_network_acl)
  public_subnet_tags         = local.public_subnet_tags
  private_subnet_tags        = local.private_subnet_tags

  context = merge(
    module.this.context,
    {
      name       = "subnet",
      attributes = concat(module.this.attributes, ["public"])
    }
  )

  depends_on = [
    module.vpc_base,
    aws_internet_gateway.default
  ]
}

module "tgw_subnets" {
  count                       = var.tgw_subnets_cidr_block == "" ? 0 : 1
  name                        = "tgw-subnet"
  source                      = "./modules/aws-multi-az-subnets"
  max_subnets                 = length(var.subnet_azs)
  availability_zones          = var.subnet_azs
  vpc_id                      = module.vpc_base.vpc_id
  cidr_block                  = var.tgw_subnets_cidr_block
  type                        = "private"
  nat_gateway_enabled         = false
  az_ngw_ids                  = var.public_nat_gateway_enabled ? one(module.public_subnets[*].az_ngw_ids) : {}
  private_network_acl_ingress = length(var.tgw_subnets_network_acl_ingress) > 0 ? var.tgw_subnets_network_acl_ingress : (var.strict_nacl_defaults ? local.private_nacl_ingress_strict : local.default_network_acl)
  private_network_acl_egress  = length(var.tgw_subnets_network_acl_egress) > 0 ? var.tgw_subnets_network_acl_egress : (var.strict_nacl_defaults ? local.private_nacl_egress_strict : local.default_network_acl)

  context = merge(
    module.this.context,
    {
      name       = "tgw-subnet",
      attributes = concat(module.this.attributes, ["tgw"])
    }
  )

  depends_on = [
    module.vpc_base
  ]
}

module "private_subnets" {
  count                       = var.private_subnets_cidr_block == "" ? 0 : 1
  source                      = "./modules/aws-multi-az-subnets"
  name                        = "subnet"
  max_subnets                 = length(var.subnet_azs)
  availability_zones          = var.subnet_azs
  vpc_id                      = module.vpc_base.vpc_id
  cidr_block                  = var.private_subnets_cidr_block
  type                        = "private"
  nat_gateway_enabled         = false
  az_ngw_ids                  = var.public_nat_gateway_enabled ? one(module.public_subnets[*].az_ngw_ids) : {}
  private_network_acl_ingress = length(var.private_subnets_network_acl_ingress) > 0 ? var.private_subnets_network_acl_ingress : (var.strict_nacl_defaults ? local.private_nacl_ingress_strict : local.default_network_acl)
  private_network_acl_egress  = length(var.private_subnets_network_acl_egress) > 0 ? var.private_subnets_network_acl_egress : (var.strict_nacl_defaults ? local.private_nacl_egress_strict : local.default_network_acl)
  private_subnet_tags         = local.private_subnet_tags
  public_subnet_tags          = local.public_subnet_tags

  context = merge(
    module.this.context,
    {
      name       = "subnet",
      attributes = concat(module.this.attributes, ["private"])
    }
  )

  depends_on = [
    module.vpc_base,
    module.public_subnets
  ]
}

module "public_tgw_routes" {
  count              = length(var.public_tgw_routes_cidr_blocks) > 0 && local.tgw_enabled_effective && length(module.public_subnets) > 0 ? 1 : 0
  source             = "./modules/aws-routes"
  route_table_ids    = [for item in module.public_subnets[0].az_subnet_map : item.route_table_id]
  cidr_blocks        = var.public_tgw_routes_cidr_blocks
  transit_gateway_id = var.transit_gateway_id
}

module "private_tgw_routes" {
  count              = (length(var.private_tgw_routes_cidr_blocks) > 0 && local.tgw_enabled_effective && length(module.private_subnets) > 0 ? 1 : 0)
  source             = "./modules/aws-routes"
  route_table_ids    = [for item in module.private_subnets[0].az_subnet_map : item.route_table_id]
  cidr_blocks        = var.private_tgw_routes_cidr_blocks
  transit_gateway_id = var.transit_gateway_id
}

module "private_tgw_routes_second_tgw" {
  count              = (length(var.private_tgw_routes_cidr_blocks_2) > 0 && local.second_tgw_enabled_effective && length(module.private_subnets) > 0 ? 1 : 0)
  source             = "./modules/aws-routes"
  route_table_ids    = [for item in module.private_subnets[0].az_subnet_map : item.route_table_id]
  cidr_blocks        = var.private_tgw_routes_cidr_blocks_2
  transit_gateway_id = var.transit_gateway_id_2
}

module "semi_isolated_routes" {
  count              = (length(var.semi_isolated_routed_subnets) > 0 && local.tgw_enabled_effective && length(module.private_subnets) > 0 ? 1 : 0)
  source             = "./modules/aws-routes"
  route_table_ids    = [for item in module.isolated_subnets[0].az_subnet_map : item.route_table_id]
  cidr_blocks        = var.semi_isolated_routed_subnets
  transit_gateway_id = var.transit_gateway_id
}

module "semi_isolated_routes_second_tgw" {
  count              = (length(var.semi_isolated_routed_subnets_2) > 0 && local.second_tgw_enabled_effective && length(module.private_subnets) > 0 ? 1 : 0)
  source             = "./modules/aws-routes"
  route_table_ids    = [for item in module.isolated_subnets[0].az_subnet_map : item.route_table_id]
  cidr_blocks        = var.semi_isolated_routed_subnets_2
  transit_gateway_id = var.transit_gateway_id_2
}

module "isolated_subnets" {
  count                       = var.isolated_subnets_cidr_block == "" ? 0 : 1
  source                      = "./modules/aws-multi-az-subnets"
  name                        = "subnet"
  label_value_case            = "lower"
  max_subnets                 = length(var.subnet_azs)
  availability_zones          = var.subnet_azs
  vpc_id                      = module.vpc_base.vpc_id
  cidr_block                  = var.isolated_subnets_cidr_block
  type                        = "isolated"
  nat_gateway_enabled         = false
  private_network_acl_ingress = local.isolated_acls
  private_network_acl_egress  = local.isolated_acls

  context = merge(
    module.this.context,
    {
      name       = "subnet",
      attributes = concat(module.this.attributes, ["isolated"])
    }
  )

  depends_on = [
    module.vpc_base
  ]
}

data "aws_caller_identity" "tgw_owner" {
  count = local.tgw_enabled_effective || local.second_tgw_enabled_effective ? 1 : 0
}

data "aws_ec2_transit_gateway" "primary" {
  count = local.tgw_enabled_effective ? 1 : 0
  id    = var.transit_gateway_id
}

data "aws_ec2_transit_gateway" "secondary" {
  count = local.second_tgw_enabled_effective ? 1 : 0
  id    = var.transit_gateway_id_2
}

resource "aws_ec2_transit_gateway_vpc_attachment" "default" {
  count                  = local.tgw_enabled_effective ? 1 : 0
  transit_gateway_id     = var.transit_gateway_id
  vpc_id                 = module.vpc_base.vpc_id
  subnet_ids             = values(module.tgw_subnets[0].az_subnet_ids)
  appliance_mode_support = var.tgw_vpc_attachment_appliance_mode_support
  dns_support            = var.tgw_vpc_attachment_dns_support
  ipv6_support           = var.tgw_vpc_attachment_ipv6_support

  transit_gateway_default_route_table_association = data.aws_ec2_transit_gateway.primary[0].owner_id == data.aws_caller_identity.tgw_owner[0].account_id ? var.use_default_route_tgw_rtb : null
  transit_gateway_default_route_table_propagation = data.aws_ec2_transit_gateway.primary[0].owner_id == data.aws_caller_identity.tgw_owner[0].account_id ? var.use_default_route_tgw_rtb : null

  tags = merge(
    module.this.tags,
    {
      Name = join(module.this.delimiter, [module.this.namespace, module.this.environment, module.this.stage, "tgw", "attachment"])
    }
  )

  depends_on = [
    module.vpc_base,
    module.tgw_subnets
  ]
}

resource "aws_ec2_transit_gateway_vpc_attachment" "second_tgw" {
  count                  = local.second_tgw_enabled_effective ? 1 : 0
  transit_gateway_id     = var.transit_gateway_id_2
  vpc_id                 = module.vpc_base.vpc_id
  subnet_ids             = values(module.tgw_subnets[0].az_subnet_ids)
  appliance_mode_support = var.tgw_vpc_attachment_appliance_mode_support_2
  dns_support            = var.tgw_vpc_attachment_dns_support_2
  ipv6_support           = var.tgw_vpc_attachment_ipv6_support_2

  transit_gateway_default_route_table_association = data.aws_ec2_transit_gateway.secondary[0].owner_id == data.aws_caller_identity.tgw_owner[0].account_id ? var.use_default_route_tgw_rtb_2 : null
  transit_gateway_default_route_table_propagation = data.aws_ec2_transit_gateway.secondary[0].owner_id == data.aws_caller_identity.tgw_owner[0].account_id ? var.use_default_route_tgw_rtb_2 : null

  tags = merge(
    module.this.tags,
    {
      Name = join(module.this.delimiter, [module.this.namespace, module.this.environment, module.this.stage, "second", "tgw", "attachment"])
    }
  )

  depends_on = [
    module.vpc_base,
    module.tgw_subnets
  ]
}

resource "aws_route53_zone" "PrivateZone" {
  count = var.private_zone_name == "" ? 0 : 1
  name  = var.private_zone_name

  tags = merge(
    module.this.tags,
    {
      name = var.private_zone_name
    }
  )

  vpc {
    vpc_id = module.vpc_base.vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  depends_on = [
    module.vpc_base
  ]
}

resource "aws_route53_resolver_rule_association" "this" {
  for_each         = var.resolver_rule_ids
  resolver_rule_id = each.key
  vpc_id           = module.vpc_base.vpc_id
}

resource "aws_vpc_endpoint" "s3_gateway" {
  count             = var.s3_gateway_endpoint_enabled ? 1 : 0
  vpc_id            = module.vpc_base.vpc_id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids = concat(
    try(values(one(module.private_subnets[*].az_route_table_ids)), []),
    try(values(one(module.isolated_subnets[*].az_route_table_ids)), [])
  )
  tags = module.this.tags
}

resource "aws_vpc_endpoint" "dynamodb_gateway" {
  count             = var.dynamodb_gateway_endpoint_enabled ? 1 : 0
  vpc_id            = module.vpc_base.vpc_id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids = concat(
    try(values(one(module.private_subnets[*].az_route_table_ids)), []),
    try(values(one(module.isolated_subnets[*].az_route_table_ids)), [])
  )
  tags = module.this.tags
}

resource "aws_security_group" "interface_endpoints" {
  count       = local.interface_ep_enabled && var.interface_endpoint_security_group_id == "" ? 1 : 0
  name        = join(module.this.delimiter, [module.this.namespace, module.this.environment, module.this.stage, "vpce", "sg"])
  description = "Security group for VPC Interface Endpoints"
  vpc_id      = module.vpc_base.vpc_id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = length(var.interface_endpoint_allowed_cidrs) > 0 ? var.interface_endpoint_allowed_cidrs : [module.vpc_base.vpc_cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    module.this.tags,
    {
      Name = join(module.this.delimiter, [module.this.namespace, module.this.environment, module.this.stage, "vpce", "sg"])
    }
  )
}

locals {
  interface_endpoint_sg_id = var.interface_endpoint_security_group_id != "" ? var.interface_endpoint_security_group_id : try(aws_security_group.interface_endpoints[0].id, "")
}

resource "aws_vpc_endpoint" "ssm" {
  count               = var.ssm_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

resource "aws_vpc_endpoint" "ec2messages" {
  count               = var.ec2messages_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.ec2messages"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

resource "aws_vpc_endpoint" "ssmmessages" {
  count               = var.ssmmessages_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.ssmmessages"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

resource "aws_vpc_endpoint" "ecr_api" {
  count               = var.ecr_api_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.ecr.api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

resource "aws_vpc_endpoint" "ecr_dkr" {
  count               = var.ecr_dkr_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.ecr.dkr"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

resource "aws_vpc_endpoint" "logs" {
  count               = var.cloudwatch_logs_endpoint_enabled && length(module.private_subnets) > 0 ? 1 : 0
  vpc_id              = module.vpc_base.vpc_id
  service_name        = "com.amazonaws.${data.aws_region.current.name}.logs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = var.interface_endpoints_private_dns_enabled
  subnet_ids          = values(module.private_subnets[0].az_subnet_ids)
  security_group_ids  = [local.interface_endpoint_sg_id]
  tags                = module.this.tags
}

data "aws_region" "current" {}
