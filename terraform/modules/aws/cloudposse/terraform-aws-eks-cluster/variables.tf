# tflint-ignore: terraform_unused_declarations
variable "vpc_id" {
  type        = string
  description = "VPC ID"
  default     = null
}

variable "subnet_ids" {
  type        = list(string)
  description = "A list of subnet IDs to launch the cluster in"
}

variable "associated_security_group_ids" {
  type        = list(string)
  default     = []
  description = <<-EOT
    A list of IDs of Security Groups to associate the cluster with.
    These security groups will not be modified.
    EOT
}

variable "cluster_depends_on" {
  type        = any
  description = <<-EOT
    If provided, the EKS will depend on this object, and therefore not be created until this object is finalized.
    This is useful if you want to ensure that the cluster is not created before some other condition is met, e.g. VPNs into the subnet are created.
    EOT
  default     = null
}

variable "create_eks_service_role" {
  type        = bool
  description = "Set `false` to use existing `eks_cluster_service_role_arn` instead of creating one"
  default     = true
}

variable "eks_cluster_service_role_arn" {
  type        = string
  description = <<-EOT
    The ARN of an IAM role for the EKS cluster to use that provides permissions
    for the Kubernetes control plane to perform needed AWS API operations.
    Required if `create_eks_service_role` is `false`, ignored otherwise.
    EOT
  default     = null
}


variable "kubernetes_version" {
  type        = string
  description = "Desired Kubernetes master version. If you do not specify a value, the latest available version is used"
  default     = "1.21"
}

variable "oidc_provider_enabled" {
  type        = bool
  description = <<-EOT
    Create an IAM OIDC identity provider for the cluster, then you can create IAM roles to associate with a
    service account in the cluster, instead of using kiam or kube2iam. For more information,
    see [EKS User Guide](https://docs.aws.amazon.com/eks/latest/userguide/enable-iam-roles-for-service-accounts.html).
    EOT
  default     = false
}

variable "endpoint_private_access" {
  type        = bool
  description = "Indicates whether or not the Amazon EKS private API server endpoint is enabled. Default to AWS EKS resource and it is false"
  default     = false
}

variable "endpoint_public_access" {
  type        = bool
  description = "Indicates whether or not the Amazon EKS public API server endpoint is enabled. Default to AWS EKS resource and it is true"
  default     = true
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "Indicates which CIDR blocks can access the Amazon EKS public API server endpoint when enabled. EKS defaults this to a list with 0.0.0.0/0."
  default     = ["0.0.0.0/0"]
}

variable "service_ipv4_cidr" {
  type        = string
  description = <<-EOT
    The CIDR block to assign Kubernetes service IP addresses from.
    You can only specify a custom CIDR block when you create a cluster, changing this value will force a new cluster to be created.
    EOT
  default     = null
}

variable "kubernetes_network_ipv6_enabled" {
  type        = bool
  description = "Set true to use IPv6 addresses for Kubernetes pods and services"
  default     = false
}

variable "enabled_cluster_log_types" {
  type        = list(string)
  description = "A list of the desired control plane logging to enable. For more information, see https://docs.aws.amazon.com/en_us/eks/latest/userguide/control-plane-logs.html. Possible values [`api`, `audit`, `authenticator`, `controllerManager`, `scheduler`]"
  default     = []
}

variable "cluster_log_retention_period" {
  type        = number
  description = "Number of days to retain cluster logs. Requires `enabled_cluster_log_types` to be set. See https://docs.aws.amazon.com/en_us/eks/latest/userguide/control-plane-logs.html."
  default     = 0
}

variable "cluster_encryption_config_enabled" {
  type        = bool
  description = "Set to `true` to enable Cluster Encryption Configuration"
  default     = true
}

variable "cluster_encryption_config_kms_key_id" {
  type        = string
  description = "KMS Key ID to use for cluster encryption config"
  default     = ""
}

variable "cluster_encryption_config_kms_key_enable_key_rotation" {
  type        = bool
  description = "Cluster Encryption Config KMS Key Resource argument - enable kms key rotation"
  default     = true
}

variable "cluster_encryption_config_kms_key_deletion_window_in_days" {
  type        = number
  description = "Cluster Encryption Config KMS Key Resource argument - key deletion windows in days post destruction"
  default     = 10
}

variable "cluster_encryption_config_kms_key_policy" {
  type        = string
  description = "Cluster Encryption Config KMS Key Resource argument - key policy"
  default     = null
}

variable "cluster_encryption_config_resources" {
  type        = list(any)
  description = "Cluster Encryption Config Resources to encrypt, e.g. ['secrets']"
  default     = ["secrets"]
}

variable "permissions_boundary" {
  type        = string
  description = "If provided, all IAM roles will be created with this permissions boundary attached"
  default     = null
}

variable "cloudwatch_log_group_kms_key_id" {
  type        = string
  description = "If provided, the KMS Key ID to use to encrypt AWS CloudWatch logs"
  default     = null
}

variable "cloudwatch_log_group_class" {
  type        = string
  description = "Specified the log class of the log group. Possible values are: `STANDARD` or `INFREQUENT_ACCESS`"
  default     = null
}

variable "addons" {
  type = list(object({
    addon_name           = string
    addon_version        = optional(string, null)
    configuration_values = optional(string, null)
    # resolve_conflicts is deprecated, but we keep it for backwards compatibility
    # and because if not declared, Terraform will silently ignore it.
    resolve_conflicts           = optional(string, null)
    resolve_conflicts_on_create = optional(string, null)
    resolve_conflicts_on_update = optional(string, null)

    # If set (non-empty), we auto-create an IRSA role for this addon using:
    namespace            = optional(string, null) # e.g. "kube-system" or "external-dns"
    service_account_name = optional(string, null) # e.g. "aws-ebs-csi-driver" (defaults to addon_name)
    policy_arns          = optional(list(string), [])

    # Optional manual override
    service_account_role_arn = optional(string, null)

    pod_identity_association = optional(map(string), {})
    create_timeout           = optional(string, null)
    update_timeout           = optional(string, null)
    delete_timeout           = optional(string, null)
    additional_tags          = optional(map(string), {})
    assume_role_arns         = optional(list(string), [])
    depends_on               = optional(list(string), [])
  }))
  description = <<-EOT
  Manages aws_eks_addon resources.
  If policy_arns is provided for an addon, an IRSA role is automatically created for
  namespace/serviceaccount "<addon_name>:<addon_name>" and wired into service_account_role_arn,
  unless service_account_role_arn is explicitly provided.
  EOT
  default     = []
}

variable "addons_depends_on" {
  type        = any
  description = <<-EOT
    If provided, all addons will depend on this object, and therefore not be installed until this object is finalized.
    This is useful if you want to ensure that addons are not applied before some other condition is met, e.g. node groups are created.
    See [issue #170](https://github.com/cloudposse/terraform-aws-eks-cluster/issues/170) for more details.
    EOT
  default     = null
}

variable "bootstrap_self_managed_addons_enabled" {
  description = "Manages bootstrap of default networking addons after cluster has been created"
  type        = bool
  default     = null
}

variable "upgrade_policy" {
  type = object({
    support_type = optional(string, null)
  })
  description = "Configuration block for the support policy to use for the cluster"
  default     = null
}

variable "zonal_shift_config" {
  type = object({
    enabled = optional(bool, null)
  })
  description = "Configuration block with zonal shift configuration for the cluster"
  default     = null
}

variable "cluster_attributes" {
  type        = list(string)
  description = "Override label module default cluster attributes"
  default     = ["cluster"]
}

variable "access_config" {
  type = object({
    authentication_mode                         = optional(string, "API")
    bootstrap_cluster_creator_admin_permissions = optional(bool, false)
  })
  description = "Access configuration for the EKS cluster."
  default     = {}
  nullable    = false

  validation {
    condition     = !contains(["CONFIG_MAP"], var.access_config.authentication_mode)
    error_message = "The CONFIG_MAP authentication_mode is not supported."
  }
}

variable "access_entries_for_nodes" {
  # We use a map instead of an object because if a user supplies
  # an object with an unexpected key, Terraform simply ignores it,
  # leaving us with no way to detect the error.
  type        = map(list(string))
  description = <<-EOT
    Map of list of IAM roles for the EKS non-managed worker nodes.
    The map key is the node type, either `EC2_LINUX` or `EC2_WINDOWS`,
    and the list contains the IAM roles of the nodes of that type.
    There is no need for or utility in creating Fargate access entries, as those
    are always created automatically by AWS, just as with managed nodes.
    Use when Principal ARN is not known at plan time.
    EOT
  default     = {}
  nullable    = false
  validation {
    condition = length([for k in keys(var.access_entries_for_nodes) : k if !contains(["EC2_LINUX", "EC2_WINDOWS"], k)]) == 0
    error_message = format(<<-EOS
      The access_entries_for_nodes object can only contain the EC2_LINUX and EC2_WINDOWS attributes:
      Keys "%s" not allowed.
      EOS
    , join("\", \"", [for k in keys(var.access_entries_for_nodes) : k if !contains(["EC2_LINUX", "EC2_WINDOWS"], k)]))
  }
  validation {
    condition     = !(contains(keys(var.access_entries_for_nodes), "FARGATE_LINUX"))
    error_message = <<-EOM
      Access entries of type "FARGATE_LINUX" are not supported because they are
      automatically created by AWS EKS and should not be managed by Terraform.
      EOM
  }
}

## Limited support for modifying the EKS-managed Security Group
## In the future, even this limited support may be removed

variable "managed_security_group_rules_enabled" {
  type        = bool
  description = "Flag to enable/disable the ingress and egress rules for the EKS managed Security Group"
  default     = true
}

variable "allowed_security_group_ids" {
  type        = list(string)
  default     = []
  description = <<-EOT
    A list of IDs of Security Groups to allow access to the cluster.
    EOT
}

variable "allowed_cidr_blocks" {
  type        = list(string)
  default     = []
  description = <<-EOT
    A list of IPv4 CIDRs to allow access to the cluster.
    The length of this list must be known at "plan" time.
    EOT
}

variable "custom_ingress_rules" {
  type = list(object({
    description              = string
    from_port                = number
    to_port                  = number
    protocol                 = string
    source_security_group_id = string
  }))
  default     = []
  description = <<-EOT
    A List of Objects, which are custom security group rules that
    EOT
}

variable "remote_network_config" {
  description = "Configuration block for the cluster remote network configuration"
  type = object({
    remote_node_networks_cidrs = list(string)
    remote_pod_networks_cidrs  = optional(list(string))
  })
  default = null
}




variable "volume_size" {
  type        = string
  description = "Size of the managed node group's root EBS volume, expressed in GiB (for example, 100GiB)"
  default     = "20GiB"

  validation {
    condition     = can(regex("^[1-9][0-9]*GiB$", var.volume_size))
    error_message = "volume_size must be a positive integer followed by GiB, for example 100GiB."
  }
}

variable "volume_type" {
  type        = string
  description = "Type of the managed node group's root EBS volume"
  default     = "gp3"
}

variable "volume_encrypted" {
  type        = bool
  description = "Whether the managed node group's root EBS volume is encrypted"
  default     = true
}

variable "karpenter" {
  type        = string
  description = "Whether Karpenter resources are managed for this cluster. Valid values are enabled or disabled."
  default     = "enabled"

  validation {
    condition     = contains(["enabled", "disabled"], var.karpenter)
    error_message = "karpenter must be either enabled or disabled."
  }
}

variable "karpenter_subnet_selector_tags" {
  type        = map(string)
  description = "Tags the Karpenter EC2NodeClasses select subnets by. The VPC module sets them on its private subnets and outputs them as karpenter_subnet_selector_tags."
  default     = {}

  validation {
    condition     = var.karpenter == "disabled" || length(var.karpenter_subnet_selector_tags) > 0
    error_message = "karpenter_subnet_selector_tags must be set when karpenter is enabled."
  }
}

variable "force_update_version" {
  type        = bool
  description = "Force managed node group version updates if pods cannot be drained due to PodDisruptionBudget constraints."
  default     = false
}

variable "ami_type" {
  type        = string
  description = "Type of Amazon Machine Image (AMI) associated with the EKS Node Group"
  default     = "AL2_x86_64"
}

variable "capacity_type" {
  type        = string
  description = "Capacity type for the EKS Node Group (e.g., ON_DEMAND, SPOT)"
  default     = "ON_DEMAND"
}

variable "instance_types" {
  type        = list(string)
  description = "List of instance types associated with the EKS Node Group"
  default     = ["t3.medium"]
}

variable "desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}

variable "max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 3
}

variable "kubernetes_labels" {
  type        = map(string)
  description = "Key-value mapping of Kubernetes labels"
  default     = {}
}

variable "create_eks_workers_role" {
  type        = bool
  description = "Whether to create the IAM role for EKS worker nodes (node groups) in this module"
  default     = true
}

variable "eks_workers_role_arn" {
  type        = string
  description = "Existing IAM role ARN for EKS worker nodes. Used when create_eks_workers_role=false"
  default     = ""
}

variable "eks_workers_role_permissions_boundary" {
  type        = string
  description = "Optional permissions boundary for the worker node role"
  default     = null
}

variable "eks_workers_role_policy_arns" {
  type        = list(string)
  description = "Additional policy ARNs to attach to the worker node role"
  default     = []
}

variable "eks_workers_ecr_pull_through_cache_import_repository_arns" {
  type        = list(string)
  description = "ECR repository ARNs where worker nodes may create and import pull-through cache images."
  default     = []
}

variable "eks_workers_role_cni_policy_enabled" {
  type        = bool
  description = "Attach AmazonEKS_CNI_Policy to the worker role (old pattern; IRSA recommended)"
  default     = true
}
variable "irsa_roles" {
  description = "Map of IRSA role definitions to create for this cluster."
  type = map(object({
    role_name_prefix = optional(string, null)

    # ["namespace:serviceaccount", ...]
    namespace_service_accounts = list(string)

    # Attach existing IAM policies (managed or custom)
    policy_arns = optional(list(string), [])

    # Attach inline policies (name => JSON policy string)
    inline_policies = optional(map(string), {})

    # NEW: optionally create Kubernetes ServiceAccounts for each namespace:sa pair
    create_serviceaccount = optional(bool, false)
  }))
  default = {}
}


variable "sso_access_map" {
  description = <<-EOT
    Map of Identity Center (SSO) permission set name => EKS access config.

    Key: Permission set name (e.g. AWSAdministratorAccess)
    Value: EKS policy + access scope for that permission set in this account/region.

    This module will discover the AWSReservedSSO_<PermissionSetName>_* IAM role ARN
    and automatically create aws_eks_access_entry + aws_eks_access_policy_association.
  EOT

  type = map(object({
    # One of: ClusterAdmin, Admin, Edit, View (or full policy ARN if you prefer)
    policy = string

    # access scope
    access_scope = optional(object({
      type       = optional(string, "cluster") # "cluster" or "namespace"
      namespaces = optional(list(string), null)
    }), {})
  }))

  default  = {}
  nullable = false
}

variable "sso_region" {
  description = "The region where AWS Identity Center (SSO) is provisioned. Used to discover the AWSReservedSSO IAM roles."
  type        = string
  default     = "eu-west-2"
}

# S3 Bucket Configuration
variable "create_cluster_bucket" {
  type        = bool
  description = "Create a default S3 bucket with the cluster name for cluster workloads"
  default     = true
}

variable "create_secrets" {
  type        = bool
  description = "Whether to create Kubernetes secrets (ExternalSecrets and ClusterSecretStores)"
  default     = true
}

variable "create_external_secrets_operator" {
  type        = bool
  description = "Whether to deploy External Secrets Operator and its IRSA service account. Defaults to create_secrets when unset."
  default     = null
  nullable    = true
}

variable "additional_s3_buckets" {
  type        = list(string)
  description = "List of additional S3 bucket names to create for this cluster"
  default     = []
}

variable "s3_bucket_versioning" {
  type        = bool
  description = "Enable versioning on S3 buckets"
  default     = true
}

variable "s3_bucket_force_destroy" {
  type        = bool
  description = "Allow bucket deletion even if not empty (use with caution)"
  default     = false
}

#secrets manager configuration
variable "kms_key_id" {
  description = "The ID of the KMS key used to encrypt the secret. If not specified, the default AWS-managed key for Secrets Manager will be used."
  type        = string
  default     = null
}

variable "name_prefix" {
  description = "A prefix added to the secret name to ensure uniqueness. Typically used to indicate the environment or project."
  type        = string
  default     = null
}

variable "policy" {
  description = "A JSON-formatted policy that specifies who can access the secret and under what conditions."
  type        = string
  default     = null
}

variable "recovery_window_in_days" {
  description = "The number of days during which the secret can be recovered before it is permanently deleted."
  type        = number
  default     = 0
}

variable "replica" {
  description = "A list of maps that define the replication configuration for the secret, with each map containing the 'region' (Required) and 'kms_key_id' (Optional) fields. 'kms_key_id' can be the ARN, Key ID, or Alias of the AWS KMS key within the region the secret is replicated to. If not specified, Secrets Manager defaults to using the AWS account's default KMS key (aws/secretsmanager) in the region."
  type = list(object({
    region     = string
    kms_key_id = optional(string)
  }))
  default = []
}


variable "force_overwrite_replica_secret" {
  description = "A boolean flag indicating whether to overwrite an existing replica secret in the target region. Defaults to false."
  type        = bool
  default     = false
}

variable "base64_encode_secret" {
  description = "Specifies whether to encode the secret string or not."
  type        = bool
  default     = false
}

variable "version_stages" {
  description = "Specifies a list of staging labels that are attached to this version of the secret. A staging label must be unique to a single version of the secret."
  type        = list(string)
  default     = ["AWSCURRENT"]
}

variable "rotate_secret" {
  description = "Specifies whether to rotate the secret."
  type        = bool
  default     = false
}

variable "rotate_immediately" {
  description = "Specifies whether to rotate the secret immediately or wait until the next scheduled rotation window. Defaults to true."
  type        = bool
  default     = true
}

variable "rotation_lambda_arn" {
  description = "Specifies the ARN of the Lambda function that can rotate the secret. Must be supplied if the secret is not managed by AWS."
  type        = string
  default     = ""
}

variable "rotation_rules" {
  description = "A structure that defines the rotation configuration for this secret."
  type = object({
    automatically_after_days = optional(number, 0)
    duration                 = optional(string, "")
    schedule_expression      = optional(string, "")
  })
  default = {}
}

variable "aws_region" {
  description = "Region to deploy the resources"
  default     = "eu-west-2"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile name used to access this account"
  type        = string
  default     = null
}

variable "trusted_organization_id" {
  type        = string
  default     = null
  description = "AWS Organizations id required of the principal that assumes the shared-account external-dns role. Null adds no condition."
}
