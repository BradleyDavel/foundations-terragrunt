locals {
  discovery_tag_value      = aws_eks_cluster.default[0].name
  karpenter_node_role_name = "karpenter-${local.discovery_tag_value}"
}

# Karpenter default EC2NodeClass and NodePool
resource "kubectl_manifest" "karpenter_default_ec2_node_class" {
  count = local.enabled && local.karpenter_enabled ? 1 : 0

  yaml_body = <<YAML
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: default
spec:
  role: "${local.karpenter_node_role_name}"
  amiSelectorTerms:
  - alias: al2023@latest
  blockDeviceMappings:
  - deviceName: /dev/xvda
    ebs:
      volumeSize: ${module.this.environment == "prod" ? "50Gi" : "100Gi"}
      volumeType: gp3
      encrypted: true
      deleteOnTermination: true
  kubelet:
    systemReserved:
      cpu: 100m
      memory: 100Mi
  securityGroupSelectorTerms:
  - id: ${local.cluster_security_group_id}
  subnetSelectorTerms:
  - tags:
%{for key, value in var.karpenter_subnet_selector_tags~}
      ${key}: "${value}"
%{endfor~}
  tags:
    IntentLabel: ${module.this.environment == "prod" ? "apps" : "preprod"}
    KarpenterNodePoolName: default
    NodeType: default
    intent: ${module.this.environment == "prod" ? "apps" : "preprod"}
    karpenter.sh/discovery: ${local.discovery_tag_value}
    project: ${local.discovery_tag_value}
YAML
  depends_on = [
    aws_eks_cluster.default[0],
    module.eks_blueprints_addons,
  ]
}

resource "kubectl_manifest" "karpenter_llm_gpu_ec2_node_class" {
  count = local.enabled && local.karpenter_enabled ? 1 : 0

  yaml_body = <<YAML
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: llm-gpu
spec:
  instanceStorePolicy: RAID0
  role: "${local.karpenter_node_role_name}"
  amiSelectorTerms:
  - alias: al2023@latest
  blockDeviceMappings:
  - deviceName: /dev/xvda
    ebs:
      volumeSize: 100Gi
      volumeType: gp3
      throughput: 600
      encrypted: true
      deleteOnTermination: true
  securityGroupSelectorTerms:
  - id: ${local.cluster_security_group_id}
  subnetSelectorTerms:
  - tags:
%{for key, value in var.karpenter_subnet_selector_tags~}
      ${key}: "${value}"
%{endfor~}
  tags:
    IntentLabel: llm-workload
    KarpenterNodePoolName: llm-workload
    NodeType: llm-workload
    intent: llm-workload
    karpenter.sh/discovery: ${local.discovery_tag_value}
    project: ${local.discovery_tag_value}
  userData: |
    apiVersion: node.eks.aws/v1alpha1
    kind: NodeConfig
    spec:
      featureGates:
        FastImagePull: true
YAML
  depends_on = [
    aws_eks_cluster.default[0],
    module.eks_blueprints_addons,
  ]
}

resource "kubectl_manifest" "karpenter_temp_node_pool" {
  count = local.enabled && local.karpenter_enabled && module.this.environment != "prod" ? 1 : 0

  yaml_body = <<YAML
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: temp-node
spec:
  template:
    metadata:
      labels:
        intent: temp-node
    spec:
      taints:
        - key: intent
          value: temp-node
          effect: NoSchedule
      requirements:
        - key: node.kubernetes.io/instance-type
          operator: In
          values: ["t3a.small", "t3.small", "t3a.medium", "t3.medium"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["spot", "on-demand"]
      nodeClassRef:
        name: default
        group: karpenter.k8s.aws
        kind: EC2NodeClass
  disruption:
    consolidationPolicy: WhenEmpty
    consolidateAfter: 10m
YAML
  depends_on = [
    aws_eks_cluster.default[0],
    module.eks_blueprints_addons,
    kubectl_manifest.karpenter_default_ec2_node_class[0],
  ]
}

resource "kubectl_manifest" "karpenter_default_node_pool" {
  count = local.enabled && local.karpenter_enabled && module.this.environment == "prod" ? 1 : 0
  yaml_body = <<YAML
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: default
spec:
  limits:
    cpu: "16"
    memory: 64Gi
  template:
    metadata:
      labels:
        intent: apps
    spec:
      taints:
        - key: intent
          value: apps
          effect: NoSchedule
      requirements:
        - key: kubernetes.io/arch
          operator: In
          values: ["amd64"]
        - key: node.kubernetes.io/instance-type
          operator: In
          values: ["t8i.medium", "t3a.medium", "t3.medium", "t3a.large", "t3.large"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["on-demand"]
      nodeClassRef:
        name: default
        group: karpenter.k8s.aws
        kind: EC2NodeClass
      expireAfter: 720h
      terminationGracePeriod: 30m
  disruption:
    consolidationPolicy: WhenEmptyOrUnderutilized
    consolidateAfter: 30m
    budgets:
      - nodes: "1"
YAML
  depends_on = [
    aws_eks_cluster.default[0],
    module.eks_blueprints_addons,
    kubectl_manifest.karpenter_default_ec2_node_class[0],
  ]
}
