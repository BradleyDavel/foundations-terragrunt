variable "externaldns_public_zone_ids" {
  description = "Public Route53 hosted zone IDs in the account selected by aws.shared. Empty disables public ExternalDNS."
  type        = list(string)
  default     = []
}

variable "externaldns_private_zone_ids" {
  description = "Private Route53 hosted zone IDs in the account selected by aws.shared. Empty disables private ExternalDNS."
  type        = list(string)
  default     = []
}

locals {
  externaldns_public_enabled  = local.enabled && length(var.externaldns_public_zone_ids) > 0
  externaldns_private_enabled = local.enabled && length(var.externaldns_private_zone_ids) > 0
  externaldns_enabled         = local.externaldns_public_enabled || local.externaldns_private_enabled

  externaldns_namespace                    = "external-dns"
  externaldns_public_service_account_name  = "public-external-dns"
  externaldns_private_service_account_name = "private-external-dns"

  externaldns_oidc_provider_url = replace(one(aws_iam_openid_connect_provider.default[*].url), "https://", "")

  externaldns_public_role_name         = substr("${module.label.id}-public-external-dns", 0, 64)
  externaldns_private_role_name        = substr("${module.label.id}-private-external-dns", 0, 64)
  externaldns_public_shared_role_name  = substr("${module.label.id}-shared-public-external-dns", 0, 64)
  externaldns_public_txt_owner_id      = "${module.label.id}-public"
  externaldns_private_txt_owner_id     = "${module.label.id}-private"
  externaldns_public_hosted_zone_arns  = [for zone_id in var.externaldns_public_zone_ids : "arn:aws:route53:::hostedzone/${zone_id}"]
  externaldns_private_hosted_zone_arns = [for zone_id in var.externaldns_private_zone_ids : "arn:aws:route53:::hostedzone/${zone_id}"]

  externaldns_private_shared_role_name = substr("${module.label.id}-shared-private-external-dns", 0, 64)
}

data "aws_route53_zone" "externaldns_private" {
  provider = aws.shared
  for_each = local.externaldns_public_enabled ? toset(var.externaldns_private_zone_ids) : toset([])

  zone_id = each.value
}

resource "kubernetes_namespace_v1" "externaldns" {
  count = local.externaldns_enabled ? 1 : 0

  metadata {
    name = local.externaldns_namespace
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

data "aws_iam_policy_document" "externaldns_public_assume_role" {
  count = local.externaldns_public_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [one(aws_iam_openid_connect_provider.default[*].arn)]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.externaldns_oidc_provider_url}:sub"
      values   = ["system:serviceaccount:${local.externaldns_namespace}:${local.externaldns_public_service_account_name}"]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.externaldns_oidc_provider_url}:aud"
      values   = ["sts.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "externaldns_public" {
  count = local.externaldns_public_enabled ? 1 : 0

  name               = local.externaldns_public_role_name
  assume_role_policy = one(data.aws_iam_policy_document.externaldns_public_assume_role[*].json)
  tags               = module.label.tags

  depends_on = [
    aws_iam_openid_connect_provider.default,
  ]
}

data "aws_iam_policy_document" "externaldns_public_assume_shared" {
  count = local.externaldns_public_enabled ? 1 : 0

  statement {
    actions   = ["sts:AssumeRole"]
    resources = [one(aws_iam_role.externaldns_public_shared[*].arn)]
  }
}

resource "aws_iam_role_policy" "externaldns_public_assume_shared" {
  count = local.externaldns_public_enabled ? 1 : 0

  name   = "assume-shared-public-external-dns"
  role   = one(aws_iam_role.externaldns_public[*].id)
  policy = one(data.aws_iam_policy_document.externaldns_public_assume_shared[*].json)
}

data "aws_iam_policy_document" "externaldns_public_shared_assume_role" {
  count = local.externaldns_public_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [one(aws_iam_role.externaldns_public[*].arn)]
    }

    dynamic "condition" {
      for_each = var.trusted_organization_id == null ? [] : [var.trusted_organization_id]
      content {
        test     = "StringEquals"
        variable = "aws:PrincipalOrgID"
        values   = [condition.value]
      }
    }
  }
}

resource "aws_iam_role" "externaldns_public_shared" {
  provider = aws.shared
  count    = local.externaldns_public_enabled ? 1 : 0

  name               = local.externaldns_public_shared_role_name
  assume_role_policy = one(data.aws_iam_policy_document.externaldns_public_shared_assume_role[*].json)
  tags               = module.label.tags
}

data "aws_iam_policy_document" "externaldns_public_shared_route53" {
  count = local.externaldns_public_enabled ? 1 : 0

  statement {
    sid = "AllowListHostedZones"
    actions = [
      "route53:ListHostedZones",
      "route53:ListTagsForResource",
    ]
    resources = ["*"]
  }

  statement {
    sid = "AllowListResourceRecordSets"
    actions = [
      "route53:ListResourceRecordSets",
    ]
    resources = local.externaldns_public_hosted_zone_arns
  }

  statement {
    sid = "AllowChangeResourceRecordSets"
    actions = [
      "route53:ChangeResourceRecordSets",
    ]
    resources = local.externaldns_public_hosted_zone_arns
  }

  statement {
    sid = "AllowGetChange"
    actions = [
      "route53:GetChange",
    ]
    resources = ["arn:aws:route53:::change/*"]
  }
}

resource "aws_iam_role_policy" "externaldns_public_shared_route53" {
  provider = aws.shared
  count    = local.externaldns_public_enabled ? 1 : 0

  name   = "public-external-dns-route53"
  role   = one(aws_iam_role.externaldns_public_shared[*].id)
  policy = one(data.aws_iam_policy_document.externaldns_public_shared_route53[*].json)
}

resource "kubernetes_service_account_v1" "externaldns_public" {
  count = local.externaldns_public_enabled ? 1 : 0

  metadata {
    name      = local.externaldns_public_service_account_name
    namespace = local.externaldns_namespace

    annotations = {
      "eks.amazonaws.com/role-arn" = one(aws_iam_role.externaldns_public[*].arn)
    }

    labels = {
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }

  automount_service_account_token = true

  depends_on = [
    kubernetes_namespace_v1.externaldns,
    aws_iam_role_policy.externaldns_public_assume_shared,
  ]
}

resource "helm_release" "externaldns_public" {
  count = local.externaldns_public_enabled ? 1 : 0

  name       = "public-external-dns"
  repository = "https://kubernetes-sigs.github.io/external-dns/"
  chart      = "external-dns"
  namespace  = local.externaldns_namespace
  atomic     = true
  wait       = true

  values = [
    yamlencode({
      provider = {
        name = "aws"
      }
      policy     = "upsert-only"
      registry   = "txt"
      txtOwnerId = local.externaldns_public_txt_owner_id
      sources = [
        "ingress",
        "service",
      ]
      serviceAccount = {
        create = false
        name   = local.externaldns_public_service_account_name
      }
      extraArgs = concat(
        [
          "--aws-assume-role=${one(aws_iam_role.externaldns_public_shared[*].arn)}",
          "--aws-zone-type=public",
        ],
        [for zone_id in var.externaldns_public_zone_ids : "--zone-id-filter=${zone_id}"],
        [for zone in data.aws_route53_zone.externaldns_private : "--exclude-domains=${trimsuffix(zone.name, ".")}"]
      )
    })
  ]

  depends_on = [
    kubernetes_service_account_v1.externaldns_public,
    aws_iam_role_policy.externaldns_public_shared_route53,
  ]
}

data "aws_iam_policy_document" "externaldns_private_assume_role" {
  count = local.externaldns_private_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [one(aws_iam_openid_connect_provider.default[*].arn)]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.externaldns_oidc_provider_url}:sub"
      values   = ["system:serviceaccount:${local.externaldns_namespace}:${local.externaldns_private_service_account_name}"]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.externaldns_oidc_provider_url}:aud"
      values   = ["sts.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "externaldns_private" {
  count = local.externaldns_private_enabled ? 1 : 0

  name               = local.externaldns_private_role_name
  assume_role_policy = one(data.aws_iam_policy_document.externaldns_private_assume_role[*].json)
  tags               = module.label.tags

  depends_on = [
    aws_iam_openid_connect_provider.default,
  ]
}

data "aws_iam_policy_document" "externaldns_private_shared_assume_role" {
  count = local.externaldns_private_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [one(aws_iam_role.externaldns_private[*].arn)]
    }
  }
}

resource "aws_iam_role" "externaldns_private_shared" {
  provider = aws.shared
  count    = local.externaldns_private_enabled ? 1 : 0

  name               = local.externaldns_private_shared_role_name
  assume_role_policy = one(data.aws_iam_policy_document.externaldns_private_shared_assume_role[*].json)
  tags               = module.label.tags
}

data "aws_iam_policy_document" "externaldns_private_shared_route53" {
  count = local.externaldns_private_enabled ? 1 : 0

  statement {
    sid = "AllowListHostedZones"
    actions = [
      "route53:ListHostedZones",
      "route53:ListTagsForResource",
    ]
    resources = ["*"]
  }

  statement {
    sid = "AllowListResourceRecordSets"
    actions = [
      "route53:ListResourceRecordSets",
    ]
    resources = local.externaldns_private_hosted_zone_arns
  }

  statement {
    sid = "AllowChangeResourceRecordSets"
    actions = [
      "route53:ChangeResourceRecordSets",
    ]
    resources = local.externaldns_private_hosted_zone_arns
  }

  statement {
    sid = "AllowGetChange"
    actions = [
      "route53:GetChange",
    ]
    resources = ["arn:aws:route53:::change/*"]
  }
}

resource "aws_iam_role_policy" "externaldns_private_shared_route53" {
  provider = aws.shared
  count    = local.externaldns_private_enabled ? 1 : 0

  name   = "private-external-dns-route53"
  role   = one(aws_iam_role.externaldns_private_shared[*].id)
  policy = one(data.aws_iam_policy_document.externaldns_private_shared_route53[*].json)
}

data "aws_iam_policy_document" "externaldns_private_assume_shared" {
  count = local.externaldns_private_enabled ? 1 : 0

  statement {
    actions   = ["sts:AssumeRole"]
    resources = [one(aws_iam_role.externaldns_private_shared[*].arn)]
  }
}

resource "aws_iam_role_policy" "externaldns_private_assume_shared" {
  count = local.externaldns_private_enabled ? 1 : 0

  name   = "assume-shared-private-external-dns"
  role   = one(aws_iam_role.externaldns_private[*].id)
  policy = one(data.aws_iam_policy_document.externaldns_private_assume_shared[*].json)
}

resource "kubernetes_service_account_v1" "externaldns_private" {
  count = local.externaldns_private_enabled ? 1 : 0

  metadata {
    name      = local.externaldns_private_service_account_name
    namespace = local.externaldns_namespace

    annotations = {
      "eks.amazonaws.com/role-arn" = one(aws_iam_role.externaldns_private[*].arn)
    }

    labels = {
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }

  automount_service_account_token = true

  depends_on = [
    kubernetes_namespace_v1.externaldns,
    aws_iam_role_policy.externaldns_private_assume_shared,
  ]
}

resource "helm_release" "externaldns_private" {
  count = local.externaldns_private_enabled ? 1 : 0

  name       = "private-external-dns"
  repository = "https://kubernetes-sigs.github.io/external-dns/"
  chart      = "external-dns"
  namespace  = local.externaldns_namespace
  atomic     = true
  wait       = true

  values = [
    yamlencode({
      provider = {
        name = "aws"
      }
      policy     = "upsert-only"
      registry   = "txt"
      txtOwnerId = local.externaldns_private_txt_owner_id
      sources = [
        "ingress",
        "service",
      ]
      serviceAccount = {
        create = false
        name   = local.externaldns_private_service_account_name
      }
      extraArgs = concat(
        [
          "--aws-assume-role=${one(aws_iam_role.externaldns_private_shared[*].arn)}",
          "--aws-zone-type=private",
        ],
        [for zone_id in var.externaldns_private_zone_ids : "--zone-id-filter=${zone_id}"]
      )
    })
  ]

  depends_on = [
    kubernetes_service_account_v1.externaldns_private,
    aws_iam_role_policy.externaldns_private_assume_shared,
    aws_iam_role_policy.externaldns_private_shared_route53,
  ]
}
