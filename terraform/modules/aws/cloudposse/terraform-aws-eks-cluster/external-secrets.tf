locals {
  create_external_secrets_operator = coalesce(var.create_external_secrets_operator, var.create_secrets)
}

resource "kubernetes_namespace" "external-secrets" {
  count = local.create_external_secrets_operator ? 1 : 0

  metadata {
    name = "external-secrets"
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

resource "kubernetes_service_account_v1" "aws_secrets_reader" {
  count = local.create_external_secrets_operator ? 1 : 0

  metadata {
    name      = "aws-secrets"
    namespace = "external-secrets"

    annotations = {
      "eks.amazonaws.com/role-arn" = module.irsa_roles["aws_secrets"].iam_role_arn
    }
  }
  lifecycle {
    ignore_changes = all
  }

  depends_on = [aws_eks_cluster.default, kubernetes_namespace.external-secrets]
}

resource "helm_release" "external_secrets" {
  count            = local.create_external_secrets_operator ? 1 : 0
  name             = "external-secrets"
  namespace        = "external-secrets"
  create_namespace = false

  repository = "https://charts.external-secrets.io"
  chart      = "external-secrets"
  version    = "0.14.3" # pin a version

  # Ensure CRDs are installed (required)
  set {
    name  = "installCRDs"
    value = "true"
  }

  # Use the pre-created ServiceAccount (external-secrets/aws-secrets)
  set {
    name  = "serviceAccount.create"
    value = "false"
  }
  set {
    name  = "serviceAccount.name"
    value = "aws-secrets"
  }


  depends_on = [
    aws_eks_cluster.default, aws_eks_node_group.default,
    kubernetes_service_account_v1.aws_secrets_reader,
  ]
}

resource "helm_release" "reloader" {
  count            = var.create_secrets ? 1 : 0
  name             = "reloader"
  namespace        = "reloader"
  create_namespace = true

  repository = "https://stakater.github.io/stakater-charts"
  chart      = "reloader"
  version    = "2.2.8" # pin chart version :contentReference[oaicite:1]{index=1}

  # GitOps-friendly: Reloader mutates ONLY pod-template annotations on reload (plays nicer with ArgoCD)
  set {
    name  = "reloader.reloadStrategy"
    value = "annotations"
  }

  # Usually what you want with ESO in multiple namespaces (watch all namespaces)
  set {
    name  = "reloader.watchGlobally"
    value = "true"
  }

  # Optional: only if you want "auto" behavior across workloads by default.
  # If you set this true, then workloads can opt-out with reloader.stakater.com/auto: "false"
  set {
    name  = "reloader.autoReloadAll"
    value = "true"
  }

  # RBAC on (needed)
  set {
    name  = "rbac.enabled"
    value = "true"
  }

  # Optional: If you prefer explicit SA naming
  set {
    name  = "serviceAccount.create"
    value = "true"
  }
  set {
    name  = "serviceAccount.name"
    value = "reloader"
  }

  depends_on = [
    aws_eks_cluster.default,
    aws_eks_node_group.default,
    aws_eks_access_entry.map,
    aws_eks_access_policy_association.map,
  ]
}

resource "kubectl_manifest" "eso_clustersecretstore" {
  count     = var.create_secrets ? 1 : 0
  yaml_body = <<YAML
apiVersion: external-secrets.io/v1beta1
kind: ClusterSecretStore
metadata:
  name: aws-secrets
spec:
  provider:
    aws:
      service: SecretsManager
      region: ${var.aws_region}
      auth:
        jwt:
          serviceAccountRef:
            name: aws-secrets
            namespace: external-secrets
YAML

  depends_on = [
    helm_release.external_secrets
  ]
}

resource "kubectl_manifest" "eso_clustersecretstore_ssm" {
  count     = var.create_secrets ? 1 : 0
  yaml_body = <<YAML
apiVersion: external-secrets.io/v1beta1
kind: ClusterSecretStore
metadata:
  name: aws-ssm
spec:
  provider:
    aws:
      service: ParameterStore
      region: ${var.aws_region}
      auth:
        jwt:
          serviceAccountRef:
            name: aws-secrets
            namespace: external-secrets
YAML

  depends_on = [
    helm_release.external_secrets
  ]
}
