locals {
  enabled            = module.this.enabled
  node_group_enabled = local.enabled
  node_group_custom_launch_template_enabled = (
    var.volume_size != "20GiB" ||
    var.volume_type != "gp3" ||
    !var.volume_encrypted
  )

  use_ipv6 = var.kubernetes_network_ipv6_enabled

  aws_region = var.aws_region

  karpenter_enabled = var.karpenter == "enabled"

  eks_cluster_id = one(aws_eks_cluster.default[*].id)

  cluster_encryption_config = {
    resources = var.cluster_encryption_config_resources

    provider_key_arn = local.enabled && var.cluster_encryption_config_enabled && var.cluster_encryption_config_kms_key_id == "" ? (
      one(aws_kms_key.cluster[*].arn)
    ) : var.cluster_encryption_config_kms_key_id
  }

  cloudwatch_log_group_name = "/aws/eks/${module.label.id}/cluster"
}

module "label" {
  source  = "cloudposse/label/null"
  version = "0.25.0"

  attributes = var.cluster_attributes

  context = module.this.context
}

data "aws_partition" "current" {
  count = local.enabled ? 1 : 0
}

data "aws_caller_identity" "current" {}

resource "aws_cloudwatch_log_group" "default" {
  count             = local.enabled && length(var.enabled_cluster_log_types) > 0 ? 1 : 0
  name              = local.cloudwatch_log_group_name
  retention_in_days = var.cluster_log_retention_period
  kms_key_id        = var.cloudwatch_log_group_kms_key_id
  tags              = module.label.tags
  log_group_class   = var.cloudwatch_log_group_class
}

resource "aws_kms_key" "cluster" {
  count                   = local.enabled && var.cluster_encryption_config_enabled && var.cluster_encryption_config_kms_key_id == "" ? 1 : 0
  description             = "EKS Cluster ${module.label.id} Encryption Config KMS Key"
  enable_key_rotation     = var.cluster_encryption_config_kms_key_enable_key_rotation
  deletion_window_in_days = var.cluster_encryption_config_kms_key_deletion_window_in_days
  policy                  = var.cluster_encryption_config_kms_key_policy
  tags                    = module.label.tags
}

resource "aws_kms_alias" "cluster" {
  count         = local.enabled && var.cluster_encryption_config_enabled && var.cluster_encryption_config_kms_key_id == "" ? 1 : 0
  name          = format("alias/%v", module.label.id)
  target_key_id = one(aws_kms_key.cluster[*].key_id)
}

resource "aws_eks_cluster" "default" {
  #bridgecrew:skip=BC_AWS_KUBERNETES_1:Allow permissive security group for public access, difficult to restrict without a VPN
  #bridgecrew:skip=BC_AWS_KUBERNETES_4:Let user decide on control plane logging, not necessary in non-production environments
  count                         = local.enabled ? 1 : 0
  name                          = module.label.id
  tags                          = module.label.tags
  role_arn                      = local.eks_service_role_arn
  version                       = var.kubernetes_version
  enabled_cluster_log_types     = var.enabled_cluster_log_types
  bootstrap_self_managed_addons = var.bootstrap_self_managed_addons_enabled

  access_config {
    authentication_mode                         = var.access_config.authentication_mode
    bootstrap_cluster_creator_admin_permissions = var.access_config.bootstrap_cluster_creator_admin_permissions
  }

  lifecycle {
    # bootstrap_cluster_creator_admin_permissions is documented as only applying
    # to the initial creation of the cluster, and being unreliable afterward,
    # so we want to ignore it except at cluster creation time.
    ignore_changes = [access_config[0].bootstrap_cluster_creator_admin_permissions]
  }

  dynamic "encryption_config" {
    #bridgecrew:skip=BC_AWS_KUBERNETES_3:Let user decide secrets encryption, mainly because changing this value requires completely destroying the cluster
    for_each = var.cluster_encryption_config_enabled ? [local.cluster_encryption_config] : []
    content {
      resources = encryption_config.value.resources
      provider {
        key_arn = encryption_config.value.provider_key_arn
      }
    }
  }

  vpc_config {
    security_group_ids      = var.associated_security_group_ids
    subnet_ids              = var.subnet_ids
    endpoint_private_access = var.endpoint_private_access
    #bridgecrew:skip=BC_AWS_KUBERNETES_2:Let user decide on public access
    endpoint_public_access = var.endpoint_public_access
    public_access_cidrs    = var.public_access_cidrs
  }

  dynamic "kubernetes_network_config" {
    for_each = local.use_ipv6 ? [] : compact([var.service_ipv4_cidr])
    content {
      service_ipv4_cidr = kubernetes_network_config.value
    }
  }

  dynamic "kubernetes_network_config" {
    for_each = local.use_ipv6 ? [true] : []
    content {
      ip_family = "ipv6"
    }
  }

  dynamic "remote_network_config" {
    for_each = var.remote_network_config != null ? [var.remote_network_config] : []

    content {
      dynamic "remote_node_networks" {
        for_each = [remote_network_config.value.remote_node_networks_cidrs]

        content {
          cidrs = remote_network_config.value.remote_node_networks_cidrs
        }
      }

      dynamic "remote_pod_networks" {
        for_each = remote_network_config.value.remote_pod_networks_cidrs != null ? [remote_network_config.value.remote_pod_networks_cidrs] : []

        content {
          cidrs = remote_network_config.value.remote_pod_networks_cidrs
        }
      }
    }
  }

  dynamic "upgrade_policy" {
    for_each = var.upgrade_policy != null ? [var.upgrade_policy] : []
    content {
      support_type = upgrade_policy.value.support_type
    }
  }

  dynamic "zonal_shift_config" {
    for_each = var.zonal_shift_config != null ? [var.zonal_shift_config] : []
    content {
      enabled = zonal_shift_config.value.enabled
    }
  }

  depends_on = [
    aws_iam_role.default,
    aws_iam_role_policy_attachment.cluster_elb_service_role,
    aws_iam_role_policy_attachment.amazon_eks_cluster_policy,
    aws_iam_role_policy_attachment.amazon_eks_service_policy,
    aws_kms_alias.cluster,
    aws_cloudwatch_log_group.default,
    var.associated_security_group_ids,
    var.cluster_depends_on,
    var.subnet_ids,
  ]
}

# Enable IAM Roles for Service Accounts through the cluster OIDC provider.
# https://docs.aws.amazon.com/eks/latest/userguide/enable-iam-roles-for-service-accounts.html

data "tls_certificate" "cluster" {
  count = local.enabled && var.oidc_provider_enabled ? 1 : 0
  url   = one(aws_eks_cluster.default[*].identity[0].oidc[0].issuer)
}

resource "aws_iam_openid_connect_provider" "default" {
  count = local.enabled && var.oidc_provider_enabled ? 1 : 0
  url   = one(aws_eks_cluster.default[*].identity[0].oidc[0].issuer)
  tags  = module.label.tags

  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [one(data.tls_certificate.cluster[*].certificates[0].sha1_fingerprint)]
}

resource "aws_launch_template" "node_group" {
  count = local.node_group_enabled && local.node_group_custom_launch_template_enabled ? 1 : 0

  name        = "${module.label.id}-node-group"
  description = "${var.volume_encrypted ? "encrypted" : "unencrypted"}-${var.volume_size}-${var.volume_type}"

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      delete_on_termination = true
      encrypted             = var.volume_encrypted
      volume_size           = tonumber(trimsuffix(var.volume_size, "GiB"))
      volume_type           = var.volume_type
    }
  }

  tags = module.this.tags
}


resource "aws_eks_node_group" "default" {
  count = local.node_group_enabled ? 1 : 0

  cluster_name    = module.label.id
  node_group_name = "${module.label.id}-node-group"

  node_role_arn = local.eks_workers_role_arn
  subnet_ids    = var.subnet_ids
  disk_size     = local.node_group_custom_launch_template_enabled ? null : tonumber(trimsuffix(var.volume_size, "GiB"))

  # pick one:
  instance_types       = var.instance_types
  ami_type             = var.ami_type
  capacity_type        = var.capacity_type
  version              = var.kubernetes_version
  force_update_version = var.force_update_version

  scaling_config {
    desired_size = var.desired_size
    min_size     = var.min_size
    max_size     = var.max_size
  }

  labels = var.kubernetes_labels

  dynamic "launch_template" {
    for_each = local.node_group_custom_launch_template_enabled ? [1] : []

    content {
      id      = aws_launch_template.node_group[0].id
      version = tostring(aws_launch_template.node_group[0].latest_version)
    }
  }

  # Optional: allow updates to desired_size outside terraform
  lifecycle {
    ignore_changes = [scaling_config[0].desired_size]
  }

  depends_on = [
    aws_eks_cluster.default,

    # make sure role + policy attachments exist before NG create
    aws_iam_role.workers,
    aws_iam_role_policy_attachment.workers_eks_worker_node_policy,
    aws_iam_role_policy_attachment.workers_ecr_readonly,
    aws_iam_role_policy_attachment.workers_cni,

    # if you’re using access entries mode (API auth), ensure it’s created first
    aws_eks_access_entry.workers_linux,
  ]

  tags = module.this.tags
}

# --- Kubernetes provider ---
provider "kubernetes" {
  host                   = one(aws_eks_cluster.default[*].endpoint)
  cluster_ca_certificate = base64decode(one(aws_eks_cluster.default[*].certificate_authority[0].data))

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args        = ["eks", "get-token", "--cluster-name", one(aws_eks_cluster.default[*].name), "--region", var.aws_region, "--profile", var.aws_profile]
  }
}


provider "helm" {
  kubernetes { #This is not an error, there is no = sign needed
    host                   = one(aws_eks_cluster.default[*].endpoint)
    cluster_ca_certificate = base64decode(one(aws_eks_cluster.default[*].certificate_authority[0].data))

    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args        = ["eks", "get-token", "--cluster-name", one(aws_eks_cluster.default[*].name), "--region", var.aws_region, "--profile", var.aws_profile]
    }
  }
}

provider "kubectl" {
  apply_retry_count      = 10
  host                   = one(aws_eks_cluster.default[*].endpoint)
  cluster_ca_certificate = base64decode(one(aws_eks_cluster.default[*].certificate_authority[0].data))
  load_config_file       = false
  lazy_load              = true

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args        = ["eks", "get-token", "--cluster-name", one(aws_eks_cluster.default[*].name), "--region", var.aws_region, "--profile", var.aws_profile]
  }
}

module "eks_blueprints_addons" {
  source  = "aws-ia/eks-blueprints-addons/aws"
  version = "1.21.0"

  cluster_name      = aws_eks_cluster.default[0].name
  cluster_endpoint  = one(aws_eks_cluster.default[*].endpoint)
  cluster_version   = aws_eks_cluster.default[0].version
  oidc_provider_arn = aws_iam_openid_connect_provider.default[0].arn

  enable_aws_load_balancer_controller = true
  aws_load_balancer_controller = {
    chart_version = "1.17.1"
    policy_statements = [
      {
        actions   = ["ec2:DescribeRouteTables"]
        resources = ["*"]
      }
    ]
    set = [
      { name = "vpcId", value = var.vpc_id },
      { name = "region", value = var.aws_region },
      { name = "extraArgs.feature-gates", value = "ALBGatewayAPI=true" }
    ]
  }

  enable_karpenter = local.karpenter_enabled

  karpenter = {
    chart_version = "1.6.8"
    # repository_username = data.aws_ecrpublic_authorization_token.token.user_name
    # repository_password = data.aws_ecrpublic_authorization_token.token.password
  }
  karpenter_enable_spot_termination          = local.karpenter_enabled
  karpenter_enable_instance_profile_creation = local.karpenter_enabled
  karpenter_node = {
    iam_role_use_name_prefix = false
  }

  depends_on = [
    aws_eks_cluster.default,
    aws_eks_node_group.default,
    aws_eks_access_entry.map,
    aws_eks_access_policy_association.map,
  ]
}
resource "kubernetes_namespace" "monitoring" {
  count = local.enabled ? 1 : 0

  metadata {
    name = "monitoring"
    labels = {
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }
  lifecycle {
    ignore_changes = all
  }

  depends_on = [
    aws_eks_cluster.default,
    aws_eks_node_group.default,
    aws_eks_access_entry.map,
    aws_eks_access_policy_association.map,
  ]
}

# The VPC module owns subnet discovery tags; forget old tag resources without destroying tags.
# Remove these migration blocks only after every cluster has been applied.
removed {
  from = aws_ec2_tag.eks_public_subnet_tags

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_ec2_tag.eks_private_subnet_tags

  lifecycle {
    destroy = false
  }
}
