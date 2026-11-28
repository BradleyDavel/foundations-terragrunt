# Resource ownership and placement

This guide defines resource ownership across AWS, Azure, GCP and Oracle.
It defines where Terragrunt units belong.
Choose the owning cloud identity first.
Then identify the resource's consumers and lifecycle.
Directory changes do not migrate existing Terraform state or cloud resources.

The repository is a reusable accelerator.
Networking baseline units include values in `inputs`.
Other catalog units retain `inputs = {}`.
They inherit `_envcommon` templates.
Set cloud identities and external integration settings for your organization.

## Cloud layouts and metadata

Each cloud has its own `root.hcl` and `_envcommon/` directory under `terragrunt/<cloud>/`.
The deployment roots contain regions, products and environments.

| Cloud | Deployment root | Identity metadata | Central shared identity |
| --- | --- | --- | --- |
| AWS | `terragrunt/aws/accounts/<account>/` | `account.hcl` | `accounts/shared-account/` |
| Azure | `terragrunt/azure/subscriptions/<subscription>/` | `subscription.hcl` | `subscriptions/shared-subscription/` |
| GCP | `terragrunt/gcp/projects/<project>/` | `project.hcl` | `projects/shared-project/` |
| Oracle | `terragrunt/oracle/tenancies/<tenancy>/compartments/<compartment>/` | `tenancy.hcl`, then `compartment.hcl` | `tenancies/shared-tenancy/compartments/shared-compartment/` |

Central shared paths are relative to their cloud directory.
Oracle uses separate management, shared, preprod and production tenancies.
Each tenancy contains compartments.
Choose the tenancy before the compartment.
A compartment does not replace the tenancy ownership boundary.

## Supported scopes

`<deployment-root>` means the cloud-specific path in the table above.
Component paths can include an instance directory.
For example, `network/vpc/main/` uses `main/` as its instance directory.

```text
<deployment-root>/
└── <region>/
    ├── region.hcl
    ├── _global/
    │   ├── product.hcl
    │   ├── environment.hcl
    │   └── <domain>/<component>/<instance>/
    └── <product>/
        ├── product.hcl
        ├── shared/
        │   ├── environment.hcl
        │   └── <domain>/<component>/<instance>/
        └── <environment>/
            ├── environment.hcl
            └── <domain>/<component>/<instance>/
```

The two shared scopes are:

- `<deployment-root>/<region>/_global/`
- `<deployment-root>/<region>/<product>/shared/`

`_global` exists only at the regional level.
Both shared scopes use `environment = "shared"`.
Regional `_global` has its own `product.hcl`.
That file defines the platform namespace and tags or labels.

Regional `_global` shares resources across products.
Product `shared` shares resources across that product's environments.
Native cloud scope still determines where you can create a service.
Keep each deployable resource group in its own Terragrunt unit.
Give each unit its own Terraform state.

### Region-level `_global`

Use `<deployment-root>/<region>/_global/` for resources that serve several products in that deployment root and region.

- Consumers can span several products.
- Ownership and lifecycle must be independent of any one product's environment.
- Select this scope from the consumers or an agreed ownership rule. Native regional scope alone does not determine the folder.
- A workload's regional `_global` must consume centrally owned services. Public DNS stays in the central shared identity's regional `_global`.

### Product-level `shared`

Use `<deployment-root>/<region>/<product>/shared/` for resources that serve several environments within one product.
This scope inherits the product's namespace and tags or labels.

- Consumers belong to the product. The resource's lifecycle must be independent of an individual environment.
- Keep product infrastructure separate from infrastructure that other products own.
- Central services also use `<product>/shared/` within the central shared identity.
- A workload product's `shared` directory must consume centrally owned resources. Do not create local replacements for those resources.

### Environment level

Use `<deployment-root>/<region>/<product>/<environment>/` for environment-specific infrastructure.
Put units under their domain and component directories.
Add an instance directory where needed.

Reusing a Terraform module across environments does not make the deployed resources shared.
Reusing a configuration pattern does not change resource ownership either.

### Central shared services

The shared account, subscription, project or tenancy owns these central services:

- Networking
- Private DNS
- Registries
- Platform clusters and databases
- Infrastructure that supports these services

Keep these services together under:

```text
<shared-deployment-root>/<region>/<product>/shared/<domain>/<component>/<instance>/
```

Central services can serve other products and workload identities.
The central shared identity keeps ownership.
Public DNS belongs at `<shared-deployment-root>/<region>/_global/`.

## Cloud identity ownership comes first

Choose the owning account, subscription, project or tenancy before the directory scope.
For Oracle, also select the compartment within that tenancy.

- **Workload identities** own application infrastructure for preprod and production.
- **The shared identity** owns central networking, DNS, container registries and assigned platform services. Serving workloads elsewhere does not transfer ownership.
- **Management accounts, subscriptions, projects, tenancies and management compartments** are exclusively for security and billing.
  They never host application workloads.
  They never host shared platform services or workload network attachments.

Workload-local IAM, budgets and monitoring keep their configured owners.

Folder placement does not authorize a move between cloud identities.
Consumers use the owner's outputs and references.
Configure explicit permissions or associations where required.
Give each resource one owning deployment/state.

## Agreed AWS resource rules

These rules define the agreed AWS service-specific ownership.
Other clouds use the common scopes and their native services.
AWS IAM, certificate and controller behavior does not automatically apply to other clouds.

| Resource | Owning account | Placement and guidance |
| --- | --- | --- |
| Application VPC | Relevant workload account | **Product `shared/` is recommended** to isolate products. Region `_global` is allowed when products intentionally share networking. Choose that option when cost and simpler networking take priority. |
| Transit Gateways | Shared account | Use product `shared/`, under `network/tgw/`. Workload accounts consume the central TGWs. |
| VPN gateways and tunnels | Shared account | Use product `shared/`, under `network/vpn/`. Keep central networking ownership. |
| Public hosted zones | **Shared account only** | Use region `_global`. Use `domain.com` as the public parent domain. |
| Private hosted zones | **Shared account only** | Use product `shared/`. Use `internal.domain.com` as the private domain. Associate the central zones with the relevant workload VPCs. |
| ACM certificates for application ALBs | Workload account containing the ALB | Use product `shared/` in the ALB's Region. Manage DNS validation records in the shared account's public zone. |
| Application ALBs | Account of the owning EKS deployment | The EKS AWS Load Balancer Controller manages these ALBs. Set grouping through the use case and cluster/Ingress configuration. There is no fixed folder-level rule. |
| EKS clusters | Workload account | **Per environment**. |
| RDS databases | Workload account | **Per environment**. |
| ElastiCache/Redis | Workload account | **Per environment**. |
| DynamoDB application tables | Workload account | **Per environment**. Use the central backend rule below for Terraform state locking. |
| Amazon MQ/RabbitMQ brokers | Workload account | **Per environment**. |
| ECR repositories and pull-through caches | **Shared account only** | Use product `shared/`, under `containers/ecr/`. Workload accounts consume the central registries/caches. |
| S3 buckets | Determined by purpose and consumers | Choose an environment, product `shared/` or regional `_global` to match application needs. Central platform buckets follow their central service's account ownership. |
| EC2 instances | Determined by purpose and consumers | **Per environment by default**. Product `shared/` or regional `_global` can hold shared instances. Central platform servers follow central-service ownership. |
| Lambda functions | Determined by purpose and consumers | Apply the EC2 rule. Use **per environment by default**. Product `shared/` or regional `_global` can hold shared functions. |
| SES sending identities/configuration | Each account that needs SES | Use product `shared/`. Share across that product's environments in the account and Region. The shared account keeps ownership of public DNS records. |
| Terraform state storage and locking | Shared account | Keep the existing central root backend configuration described below. |

These rules cover the examples agreed so far.
They do not assign a fixed placement to every resource type.
For unlisted resources, apply the scope criteria and AWS account/Region constraints.
This includes IAM/OIDC and Bedrock resources.
Do not assume that an unlisted resource must be central or environment-specific.

## Azure, GCP and Oracle placement

The current examples use these placements:

| Purpose | Azure | GCP | Oracle |
| --- | --- | --- | --- |
| Workload network | Product `shared/network/virtual-network/` | Product `shared/network/vpc/` | Product `shared/network/vcn/` |
| Public DNS | Shared subscription, regional `_global/network/dns-zone/` | Shared project, regional `_global/network/public-dns/` | Shared tenancy, regional `_global/network/public-dns-zone/` |
| Private DNS | Shared subscription, product `shared/network/private-dns-zone/` | Shared project, product `shared/network/cloud-dns/` | Shared tenancy, product `shared/network/dns-zone/` |
| Container registry | Shared subscription, product `shared/containers/container-registry/` | Shared project, product `shared/containers/artifact-registry/` | Shared tenancy, product `shared/containers/container-repository/` |
| Application clusters and databases | Per environment | Per environment | Per environment |
| Product-wide secrets and certificates | Product `shared/security/` | Product `shared/security/` | Product `shared/security/` |

Central platform clusters and databases stay in the shared identity's product `shared/`.
The per-environment rule applies to workload applications.
Keep native service capabilities and input names specific to each cloud.

GCP project creation and project IAM each have one owning unit.
Place those units in a selected home region's `_global`.
Oracle compartment creation, dynamic groups and Cloud Guard examples each have one owning unit per tenancy.
Place those units in the home region's `_global`.
Do not duplicate global resources to make regional directory trees match.

Oracle IAM-enabled Vaults, Autonomous Database and Service Connector configurations run in home-region units.
Regional vaults and databases can use existing IAM permissions.
The Service Connectors caller rejects bundled replica-bucket creation.
Place destination buckets in their own regional units.
Choose the composite networking template or standalone VCN/subnet/DRG templates for each resource.
Give each resource one state owner.

Place multicloud connectivity endpoints in the central shared identity under product `shared/network/`.
Use AWS `interconnect/`, Azure `multicloud-interconnect/` or GCP `cross-cloud-interconnect/`.
Give each endpoint its own state.
Existing transit gateways, connectivity associations and workload routes keep their own owners.

## Networking and isolation

The baseline creates networks only in shared, preprod and production identities.
It excludes management identities from workload networks and transit attachments.
It also excludes them from VPN routes and network sharing.
The shared identity owns a separate transit hub and site-to-site IPsec VPN for each regional stack.
Each stack connects only its own regional networks and external VPN gateway.
Keep the UK and US stacks separate.

The diagram shows transit attachments.
The routing contract below controls traffic between those attachments.

```mermaid
flowchart TB
  subgraph uk["UK regional stack"]
    direction LR
    ukGateway["UK external VPN gateway"] <-->|IKEv2 and BGP, two tunnels| ukVpn["UK site-to-site VPN"]
    ukVpn <--> ukHub["Shared identity: UK transit hub"]
    ukHub <--> ukShared["UK shared network"]
    ukHub <--> ukPreprod["UK preprod network"]
    ukHub <--> ukProduction["UK production network"]
  end
  subgraph us["US regional stack"]
    direction LR
    usGateway["US external VPN gateway"] <-->|IKEv2 and BGP, two tunnels| usVpn["US site-to-site VPN"]
    usVpn <--> usHub["Shared identity: US transit hub"]
    usHub <--> usShared["US shared network"]
    usHub <--> usPreprod["US preprod network"]
    usHub <--> usProduction["US production network"]
  end
```

| Traffic | Routing contract |
| --- | --- |
| Shared network to/from workload networks | Allow through the shared hub. |
| External VPN network to/from shared and workload networks | Allow the configured VPN prefixes. Provide return routes. |
| Workload network to/from another workload network | Do not allow connectivity through the hub. |
| UK stack to/from US stack, including through VPN gateways | No connectivity in the baseline. |

Network routes do not grant access to every service port.
Use security groups, NSGs and firewall rules to grant the access each application needs.
Shared services must not forward workload-to-workload traffic as an alternative transit path.

| Cloud | Hub and VPN owner | Isolation mechanism |
| --- | --- | --- |
| AWS | Shared account, product `shared/network/tgw/main` and `vpn/main` | Use the TGW default route table for automatic association and propagation. Shared VPC subnet routes cover every workload and approved VPN prefix. Workload subnet routes cover only shared and approved VPN prefixes. The TGW learns all attachment routes. VPC subnet route allowlists enforce workload isolation. |
| Azure | Shared subscription, product `shared/network/virtual-wan/main` and `vpn-gateway/main` | Shared VNet/VPN connections use the default hub table. Workloads use an isolated table. Workloads propagate only to the default table. Shared/VPN prefixes propagate to both tables. |
| GCP | Shared project, product `shared/network/network-connectivity-center/main` and `ha-vpn/main` in each region | Use one independent NCC `STAR` hub per regional stack. Use regional dynamic routing. Shared VPC and VPN spokes use `center`. Workload VPCs use `edge`. Each hub imports only its own spokes. Cloud Routers advertise only that region's cloud prefixes. |
| Oracle | Shared tenancy, product `shared/network/drg/main` | The established networking composite owns the DRG, CPE and VPN. Attachments use OCI's automatic DRG route tables and import distributions. Each identity's `drg-attachment/main` owns its VCN attachment. VCN subnet route allowlists permit shared/VPN connectivity. They exclude other workload networks. |

Keep route exchange in the native hub and connection modules.
Do not add separate routing units.
Azure needs its additional hub route table to prevent workload-to-workload connectivity.
GCP manages center/edge route tables through STAR topology.

Oracle VCN units own their subnets and subnet routes.
The generic `networking/main` examples remain unconfigured alternatives.
Do not give those examples ownership of resources that baseline VCN, DRG or attachment units already manage.

### Address plans

Keep address plans in the shared identity's regional metadata.
The example ranges are unique across clouds and regions.
Subnet and route inputs derive from that metadata.

| Cloud | Example network ranges |
| --- | --- |
| AWS | `10.20.0.0/16` onwards |
| Azure | `10.40.0.0/16` onwards |
| GCP | `10.60.0.0/16` onwards |
| Oracle | `10.80.0.0/16` onwards |

Keep these ranges disjoint from each other and from the VPN network.

### Before using the baseline

1. Set the external gateway IP, ASN, BGP peer address and VPN-side prefixes in shared `region.hcl`.
   The external gateway must support IKEv2 and BGP.
   It must support two tunnels.
   GCP's example uses a single-IP internally redundant peer.

   | Region | Example external gateway IP | Example ASN | Example VPN-side prefixes |
   | --- | --- | --- | --- |
   | UK | `203.0.113.10` | `65000` | `172.20.0.0/24` |
   | US | `203.0.113.20` | `65001` | `172.21.0.0/24` |

2. Configure both tunnels on each regional external gateway.
   Advertise only that gateway's VPN-side prefixes.
   Accept only its regional cloud prefixes.
   Keep each external gateway's routing separate from the other gateway.

3. Configure VPN key handling.
   AWS, GCP and Oracle generate tunnel secrets through their existing VPN implementations.
   Azure reads `AZURE_VPN_SHARED_KEY_UKSOUTH` for the UK region.
   It reads `AZURE_VPN_SHARED_KEY_EASTUS` for the US region.
   These values come from the local environment.
   Protect state and sensitive outputs that contain VPN keys.

4. Configure AWS Organization RAM sharing and account permissions.
   The baseline shares TGWs with explicit organization-member accounts.

5. Grant Azure access to the shared hub and connected VNets across subscriptions.

6. Grant GCP access to create spokes in workload projects.
   Grant access to use the shared hub too.
   The NCC edge-group auto-accept list contains the configured workload projects.

7. Configure Oracle [cross-tenancy DRG attachment permissions](https://docs.oracle.com/en-us/iaas/Content/Network/Tasks/drg-iam.htm).
   Both tenancies must authorize the configured operator groups.
   Compartment and tenancy OCIDs must match the local profiles.

### Regional connections

Keep gateway, network and attachment dependencies acyclic.
Attach native site-to-site VPNs to the shared transit gateway or managed hub where required.
Not all VPNs terminate inside a shared-network subnet.
Add cross-region and cross-cloud connections explicitly.
These connections must preserve workload isolation.

GCP NCC hubs and VPCs are global resources.
Each regional stack owns separate hub and VPC instances.
Keep each stack's VPCs, VPN tunnels, spokes, BGP advertisements and external peer settings separate.
Azure uses a different Virtual WAN for each regional stack.
This prevents automatic inter-hub transit.

### AWS application VPCs

Use product-level `shared` as the recommended scope:

```text
<workload-account>/<region>/<product>/shared/network/vpc/main/
```

This separates products' VPCs.
It does not separate environments within one product.
Keep EKS, RDS, cache, DynamoDB and MQ deployments environment-specific.
This rule still applies when those deployments use a product-shared VPC.

A regional VPC is an allowed alternative:

```text
<workload-account>/<region>/_global/network/vpc/main/
```

Use this scope when products intentionally share networking.
This option prioritizes cost and simpler networking.
Actual savings depend on the network design and usage.
Use security groups and routing to define access between consumers.

The shared account keeps ownership of TGWs and VPNs.
Moving a workload VPC between product and regional scopes does not move those central services.
Apply the same consumer and lifecycle criteria to Azure VNets, GCP VPCs and Oracle VCNs.
Respect each cloud's native sharing mechanisms.

## DNS and certificates

Use `domain.com` for the public domain.
Use `internal.domain.com` for the private domain.
Keep public zones central at regional `_global`.
Keep private zones central at product `shared`.

The AWS certificate and ALB arrangement is:

| Purpose | Name | Owner and scope |
| --- | --- | --- |
| Public parent zone | `domain.com` | Shared account, region `_global` |
| Private product zone | `internal.domain.com` | Shared account, product `shared/` |
| Internal application hostname | For example, `api.internal.domain.com` | Put the record in the central private zone. Point it to the internal ALB. |
| ACM validation CNAME | ACM-generated validation name | Put the record in the shared account's public DNS. |

```mermaid
flowchart LR
  subgraph workload["Workload account and ALB Region"]
    controller["EKS AWS Load Balancer Controller"] -->|Creates and owns| alb["Internal ALB"]
    certificate["ACM certificate: product shared"] -->|TLS certificate| alb
    vpc["Workload VPC"]
  end
  subgraph shared["Shared account"]
    publicZone["Public zone: domain.com, regional _global"]
    privateZone["Private zone: internal.domain.com, product shared"]
  end
  certificate -->|Validation CNAME| publicZone
  vpc -->|VPC association| privateZone
  privateZone -->|api.internal.domain.com record| alb
```

`domain.com` represents the relevant product/domain.
Associate private zones with the VPCs that need to resolve them.
Use cross-account associations when the VPC and zone owners differ.

Public hosted zones are account-wide AWS resources.
Their regional directory is the configuration home.
Give each public zone one owning unit.
Do not recreate the same zone in every Region.
Reuse a private zone through VPC associations where appropriate.
Matching directory trees do not require duplicate zones.

For ACM certificates attached to application ALBs:

- Request the certificate in the workload account that contains the ALB.
  Use the ALB's Region and product-level `shared`.
- Include the actual internal hostnames or matching wildcard names.
  `*.internal.domain.com` covers `api.internal.domain.com`.
  `*.domain.com` does not cover that extra level.
  Deeper names need their own matching names/wildcards.
- Keep service records private.
  Publish ACM validation CNAMEs in public DNS.
- Keep validation CNAMEs while the certificate remains in use.
  ACM uses them for managed renewal.

The EKS AWS Load Balancer Controller and its Kubernetes configuration own controller-created ALBs.
Terraform can own the EKS cluster, controller permissions and certificate units.
Terraform must not also manage those ALBs as standalone resources.

## Providers and Terraform state

Each cloud's `root.hcl` generates standard and shared provider configurations.
Standard providers select the current deployment identity.
Shared aliases select the central shared identity's metadata.

| Cloud root | Standard providers | Shared aliases | Shared identity metadata |
| --- | --- | --- | --- |
| [AWS](terragrunt/aws/root.hcl) | `aws` | `aws.shared` | `accounts/shared-account/account.hcl` |
| [Azure](terragrunt/azure/root.hcl) | `azurerm`, `azapi` | `azurerm.shared`, `azapi.shared` | `subscriptions/shared-subscription/subscription.hcl` |
| [GCP](terragrunt/gcp/root.hcl) | `google`, `google-beta` | `google.shared`, `google-beta.shared` | `projects/shared-project/project.hcl` |
| [Oracle](terragrunt/oracle/root.hcl) | `oci` | `oci.shared` | `tenancies/shared-tenancy/tenancy.hcl` |

```mermaid
flowchart LR
  root["root.hcl"] --> standard["Standard providers"]
  root --> shared["Shared provider aliases"]
  standard --> currentResources["Current deployment identity: resources"]
  shared --> centralResources["Central shared identity: resources"]
  root --> backend["Backend configuration and authentication"]
  backend --> state["Central Terraform state storage"]
```

Oracle generates exactly `oci` and `oci.shared`.
It maps upstream regional aliases to the standard provider internally.
A shared alias selects an identity.
Configure permissions and cross-identity trust or associations explicitly.
Configure backend authentication separately from resource providers.

Each cloud stores state in its own central backend:

| Cloud | Backend and central storage | Settings source | State key or prefix |
| --- | --- | --- | --- |
| AWS | S3 with encryption and DynamoDB locking | AWS root backend locals: profile `shared`, region `eu-west-2`, prefix `organization` | Key: `aws/${path_relative_to_include()}/terraform.tfstate` |
| Azure | Azure Storage in the shared subscription | Shared `subscription.hcl`: resource group, storage account and container | Key: `azure/${path_relative_to_include()}/terraform.tfstate` |
| GCP | GCS bucket in the shared project | Shared `project.hcl`: bucket and optional service account impersonation | Prefix: `gcp/${path_relative_to_include()}` |
| Oracle | OCI Object Storage in the shared tenancy | Shared `tenancy.hcl`: bucket, namespace, state region, profile and authentication mode | Key: `oracle/${path_relative_to_include()}/terraform.tfstate` |

AWS names its bucket `${state_bucket_prefix}-tf-state`.
It names its lock table `${state_bucket_prefix}-terraform-locks`.
Azure, GCP and Oracle use existing state storage.
Configure that storage before initialization.
Replace its placeholders too.
Oracle's native backend requires Terraform 1.12.2 or later.
Application storage placement does not change central backend storage or locking ownership.

## Applying the guidance

1. Identify the resource's purpose.
2. Choose its owning cloud identity.
3. Identify its consumers and lifecycle.
4. Apply the agreed resource rule first.
5. Select the matching environment, product or regional scope.

Keep native cloud constraints separate from directory conventions.
An AWS IAM OIDC provider must be in the same account as a role that directly trusts it.
Central administration does not make every resource deployable in the shared identity.

Use explicit dependencies/references to centrally owned resources.
Keep ownership clear when another product or environment starts consuming a resource.

### Dependency path anchors

Each `dependency.config_path` and `dependencies.paths` entry must identify one explicit target.
Derive the target from the metadata scope that owns it.
Within a cloud, use `root.hcl`, `region.hcl`, `product.hcl` or `environment.hcl`.
Between clouds, use `terragrunt/cloud.hcl`.

| Target | Anchor |
| --- | --- |
| Same environment or within the same product `shared/` directory | `environment.hcl` |
| Product `shared/` from an environment, or another environment within the same product | `product.hcl` |
| Another product or regional `_global` in the same region | `region.hcl` |
| Another region, account, subscription, project, tenancy or compartment in the same cloud | That cloud's `root.hcl` |
| Another cloud | `cloud.hcl` |

An AWS environment that consumes its product-shared VPC uses this path:

```hcl
config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
```

For cross-region or cross-identity dependencies within one cloud, use a single `dirname(find_in_parent_folders("root.hcl"))` anchor.
Append the explicit target path.
Start that path with `accounts/`, `subscriptions/`, `projects/` or `tenancies/`, as appropriate.

For cross-cloud dependencies, use the common anchor.
Include the destination cloud directory:

```hcl
config_path = "${dirname(find_in_parent_folders("cloud.hcl"))}/gcp/projects/shared-project/europe-west2/product/shared/network/cross-cloud-interconnect/main"
```

Avoid these path patterns:

- Bare `../` paths
- Nested `dirname` calls
- `get_terragrunt_dir()` traversal
- Resource-directory searches
- Conditional fallback targets

A consumer can select a regional VPC instead of the product-shared default.
Use an explicit `_global` target anchored to `region.hcl` for that selection.
Dependency wiring must reference an existing unit.
Commented module inputs and placeholder IDs do not establish Terragrunt dependencies.
Keep interconnect activation-key dependencies one-way to avoid cycles.

Use this guide to classify units before you place or move them.
Handle state separately for renames, account moves and ownership changes.
Moving a unit changes any state key derived from its path.

## AWS references

The placement rules above are repository decisions.
These references explain the AWS constraints that support those decisions:

- [Route 53 private-zone associations across accounts](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/hosted-zone-private-associate-vpcs-different-accounts.html)
- [ACM DNS validation and renewal](https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html)
- [ACM wildcard certificate coverage](https://docs.aws.amazon.com/acm/latest/userguide/acm-certificate-characteristics.html)
- [ACM regional scope](https://docs.aws.amazon.com/acm/latest/userguide/acm-overview.html)
- [ACM certificate pricing](https://aws.amazon.com/certificate-manager/pricing/)
- [SES account/Region behaviour](https://docs.aws.amazon.com/ses/latest/dg/regions.html)
- [IAM OIDC provider account requirements](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_create_oidc.html)
