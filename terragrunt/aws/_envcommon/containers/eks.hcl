locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-eks-cluster"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
}
terraform {
  source = local.base_source_url
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}


inputs = {
  name                   = "eks-cluster"
  vpc_id                 = dependency.vpc.outputs.vpc_id
  subnet_ids             = sort(values(dependency.vpc.outputs.private_az_subnet_ids))
  aws_profile            = local.account_vars.locals.aws_profile

  # The VPC module tags its subnets for Karpenter and the AWS Load Balancer Controller
  karpenter_subnet_selector_tags = dependency.vpc.outputs.karpenter_subnet_selector_tags

  associated_security_group_ids = [
    # dependency.security_groups.outputs.eks_additional_sg_id,
  ]

  # node-group inputs 
  instance_types    = ["t3.medium"]
  desired_size      = 2
  min_size          = 2
  max_size          = 2
  ami_type          = "AL2_x86_64"
  capacity_type     = "ON_DEMAND"
  volume_size       = "20GiB"
  volume_type       = "gp3"
  volume_encrypted  = true
  kubernetes_labels = { workload = "general" }
  # Karpenter inputs
  karpenter = "disabled"


  create_eks_service_role      = true
  eks_cluster_service_role_arn = null # set if create_eks_service_role = false
  eks_workers_ecr_pull_through_cache_import_repository_arns = [
    "arn:aws:ecr:${local.region_vars.locals.aws_region}:<shared-account-id>:repository/ecr-public/*",
    "arn:aws:ecr:${local.region_vars.locals.aws_region}:<shared-account-id>:repository/quay/*",
    "arn:aws:ecr:${local.region_vars.locals.aws_region}:<shared-account-id>:repository/docker-hub/*",
    "arn:aws:ecr:${local.region_vars.locals.aws_region}:<shared-account-id>:repository/ghcr/*",
  ]

  kubernetes_version = "1.35"

  oidc_provider_enabled           = true
  endpoint_private_access         = true
  endpoint_public_access          = false
  public_access_cidrs             = [""]
  service_ipv4_cidr               = null # changing this value will force a new cluster to be created
  kubernetes_network_ipv6_enabled = false

  enabled_cluster_log_types    = ["api", "authenticator", "controllerManager", "scheduler"]
  cluster_log_retention_period = 7

  cluster_encryption_config_enabled                         = true
  cluster_encryption_config_kms_key_id                      = ""
  cluster_encryption_config_kms_key_enable_key_rotation     = true
  cluster_encryption_config_kms_key_deletion_window_in_days = 10
  cluster_encryption_config_kms_key_policy                  = null
  cluster_encryption_config_resources                       = ["secrets"]

  permissions_boundary            = null
  cloudwatch_log_group_kms_key_id = null
  cloudwatch_log_group_class      = null

  # Addons, pinned to the EKS default for Kubernetes 1.35
  addons = [
    {
      addon_name           = "vpc-cni"
      addon_version        = "v1.22.4-eksbuild.10"
      namespace            = "kube-system"
      service_account_name = "aws-node"
      create_timeout       = "10m"
      policy_arns = [
        "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy",
      ]
      configuration_values = jsonencode({
        env = {
          ENABLE_PREFIX_DELEGATION = "true"
          WARM_PREFIX_TARGET       = "1"
        }
      })
    },
    {
      addon_name    = "kube-proxy"
      addon_version = "v1.35.3-eksbuild.62"
    },
    {
      addon_name                  = "coredns"
      addon_version               = "v1.13.2-eksbuild.62"
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
    },
    {
      addon_name                  = "metrics-server"
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
      namespace                   = "kube-system"
      service_account_name        = "metrics-server"
      addon_version               = "v0.9.0-eksbuild.14"
      policy_arns = [
        "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
      ]
      depends_on = ["vpc-cni", "kube-proxy", "coredns", "aws-ebs-csi-driver"]
    },
    {
      addon_name                  = "aws-ebs-csi-driver"
      addon_version               = "v1.67.2-eksbuild.1"
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
      create_timeout              = "10m"
      namespace                   = "kube-system"
      service_account_name        = "ebs-csi-controller-sa"
      policy_arns = [
        "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy",
      ]
    }
  ]
  addons_depends_on                     = null
  bootstrap_self_managed_addons_enabled = null

  upgrade_policy     = null
  zonal_shift_config = null

  cluster_attributes = ["cluster"]

  access_config = {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = false
  }
  sso_access_map = {
    AWSAIDeveloperAccess = {
      policy = "Admin"
      access_scope = {
        type       = "cluster"
        namespaces = null
      }
    }

    AWSAdministratorAccess = {
      policy = "ClusterAdmin"
      access_scope = {
        type       = "cluster"
        namespaces = null
      }
    }

    AWSDeveloperAccess = {
      policy = "Admin"
      access_scope = {
        type       = "cluster"
        namespaces = null
      }
    }
  }

  irsa_roles = {
    aws_secrets = {
      namespace_service_accounts = [
        "external-secrets:aws-secrets"
      ]

      policy_arns = [
        "arn:aws:iam::aws:policy/SecretsManagerReadWrite",
        "arn:aws:iam::aws:policy/AmazonSSMReadOnlyAccess",
      ]
    }
  }


  externaldns_public_zone_ids  = ["<zone-id>"]
  externaldns_private_zone_ids = ["<zone-id>"]

  access_entries_for_nodes = {}

  managed_security_group_rules_enabled = true
  allowed_security_group_ids           = []
  allowed_cidr_blocks                  = [""]
  trusted_organization_id              = "<org-id>"
  custom_ingress_rules                 = []

  remote_network_config = null
}
