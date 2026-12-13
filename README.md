<p align="center">
  <img src="docs/assets/foundations-brick.webp" width="148" alt="Foundations">
</p>

<h1 align="center">FOUNDATIONS · Terragrunt</h1>

<p align="center">Reusable cloud infrastructure for AWS, Azure, Google Cloud, and Oracle Cloud.</p>

<p align="center">
  <a href="#set-up-the-repository"><img src="https://img.shields.io/badge/IaC-Terragrunt-5730bd?style=flat-square" alt="Infrastructure as code · Terragrunt"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <strong>English</strong> &nbsp;·&nbsp; <a href="docs/README.es.md">Español</a> &nbsp;·&nbsp; <a href="docs/README.fr.md">Français</a> &nbsp;·&nbsp; <a href="docs/README.pt-BR.md">Português (Brasil)</a> &nbsp;·&nbsp; <a href="docs/README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <a href="#set-up-the-repository">Set up the repository</a> &nbsp;·&nbsp; <a href="#repository-structure">Repository structure</a> &nbsp;·&nbsp; <a href="#contributing">Contributing</a>
</p>

This repository contains reusable infrastructure modules and Terragrunt configuration.
It groups deployments by account, region, product and environment.

## Set up the repository

Run setup from the repository root.
Use your normal user account.

**macOS or Linux (Bash):**

```bash
bash setup/scripts/setup-tools.sh
```

**Windows 10/11 (PowerShell 5.1 or later):**

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1
```

Setup installs these tools:

- Terraform
- Terragrunt
- AWS CLI v2
- Google Cloud CLI (`gcloud`)
- Azure CLI (`az`)
- Oracle Cloud CLI (`oci`)

macOS/Linux use [Homebrew](https://docs.brew.sh/Installation).
Setup installs Homebrew if needed.
Windows uses [WinGet](https://learn.microsoft.com/windows/package-manager/winget/) from App Installer.
Packages come from the HashiCorp tap, Homebrew formulae/casks and the WinGet community repository.
Package managers install current stable releases and their dependencies.
Setup does not pin tool versions.
All four clouds require Terraform `>= 1.12.2, < 2.0`.

### Requirements

Setup needs internet access.
macOS/Linux need a supported 64-bit Intel or ARM platform.
The Linux bootstrap supports Debian/Ubuntu through `apt-get`.
It supports Fedora/RHEL through `dnf`.
For other glibc distributions, install [Homebrew and its build prerequisites](https://docs.brew.sh/Homebrew-on-Linux) first.

Follow installer prompts for administrator access or Apple's command line tools.
Run setup without `sudo`.
Windows installers can request elevation.

### Product name

Setup asks for a product name, such as `pied-piper`.
It renames the placeholder `product/` directories across all four clouds.
It sets their `product_name` values to the supplied name.
It updates dependency paths to match.
Regional `_global/` metadata keeps its `platform` namespace.
Setup preserves existing named products.

Use lowercase letters, numbers and hyphens between words.
Setup rejects empty names and whitespace.
It also rejects path separators and reserved Windows directory names.
Setup checks all destination directories before it installs tools or changes files.

For unattended runs or previews, supply the product name as a parameter:

```bash
bash setup/scripts/setup-tools.sh --product-name pied-piper --dry-run
```

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1 -ProductName pied-piper -WhatIf
```

Remove `--dry-run` or `-WhatIf` to apply the changes.
Setup keeps the configured product name on subsequent runs.
Use the product naming step before the first deployment.
Backend state keys depend on directory paths.

### Installed tools

Setup skips each CLI already available on PATH.
It installs only missing tools.
Setup needs no package manager when all six CLIs are installed.
It still checks tool versions.
Incompatible Terraform or AWS CLI v1 installations stop setup.
The error message gives an upgrade instruction.
Rerun the same command after a failure.

On macOS/Linux, setup adds a missing Homebrew PATH entry to the default Bash/Zsh profile.
For other shells, configure `brew shellenv` yourself.
Open a new terminal after installation.
Setup checks each CLI's version command before it reports success.

### Cloud access

Authenticate with your organization's existing cloud identities after setup.
Replace the account/subscription/project/tenancy placeholders before you run Terragrunt.
Replace the state storage and VPN placeholders too.
Setup installs tools without logging in or deploying infrastructure.

## Repository Structure

```text
.
├── README.md
├── ownership.md                    # Resource ownership and placement guidance
├── clear_terragrunt_cache.sh
├── setup/
│   └── scripts/
│       ├── setup-tools.sh          # macOS/Linux tools and product setup
│       └── setup-tools.ps1         # Windows tools and product setup
├── terraform/
│   └── modules/
│       ├── aws/
│       │   ├── cloudposse/          # Vendored and customized AWS modules
│       │   └── custom/              # Custom AWS modules
│       ├── azure/
│       │   ├── avm/                 # Naming callers with vendored AVMs in upstream/
│       │   └── custom/              # AVM gaps and the shared Cloud Posse label adapter
│       ├── gcp/
│       │   ├── cft/                 # Cloud Foundation Toolkit callers and upstream modules
│       │   ├── fabric/              # Cloud Foundation Fabric callers and upstream modules
│       │   └── custom/              # Shared Cloud Posse label adapter
│       ├── oracle/
│       │   ├── oci/                 # Oracle-maintained callers and vendored upstream modules
│       │   └── custom/              # Native OCI service gaps and the shared label adapter
│       └── template/                # Starting point for new modules
└── terragrunt/
    ├── cloud.hcl                    # Cross-cloud dependency path anchor
    ├── aws/
    │   ├── root.hcl                 # Metadata, providers and remote state
    │   ├── _envcommon/              # Common module sources and inputs
    │   └── accounts/                # Account deployments
    ├── azure/
    │   ├── root.hcl                 # Subscription providers, naming context and Azure state
    │   ├── _envcommon/              # Azure module sources and input templates
    │   └── subscriptions/           # Subscriptions, regions, products and environments
    ├── gcp/
    │   ├── root.hcl                 # Project providers, naming context and GCS state
    │   ├── _envcommon/              # GCP module sources and input templates
    │   └── projects/                # Projects, regions, products and environments
    └── oracle/
        ├── root.hcl                 # OCI providers, naming context and native Object Storage state
        ├── _envcommon/              # OCI module sources and input templates
        └── tenancies/               # Tenancies and their compartment deployments
```

AWS uses `accounts/<account>/`.
Azure uses `subscriptions/<subscription>/`.
GCP uses `projects/<project>/`.
Each layout follows `<region>/<product>/<environment>/<domain>/<component>/`.
A deployment can add an instance directory after the component.
Each deployment unit has a `terragrunt.hcl`.
That file includes the root configuration and its `_envcommon` defaults.

Oracle uses `tenancies/<tenancy>/compartments/<compartment>/<region>/<product>/<environment>/<domain>/<component>/<instance>/`.
The example has separate management, shared, preprod and production tenancies.
Each tenancy has a compartment.
OCI regions are `uk-london-1` and `us-ashburn-1`.
Availability-domain names depend on the tenancy.
Replace their placeholders before deployment.

### Naming

Azure callers use Cloud Posse `label/null` version `0.25.0` through their `context` input.
Set the naming inputs as follows:

| Input | Value |
| --- | --- |
| `namespace` | Product |
| `environment` | Deployment environment |
| `attributes` | Region code |
| `tenant` | Stable account/subscription discriminator |
| `name` | Component name |

Generated names follow each resource's character and length limits.
DNS zone names stay literal.
Callers keep all native AVM inputs and outputs available.
The original source stays in `upstream/`.
Caller outputs `label_id`, `label_tags` and `label_context` expose naming results.
Disabling `context.enabled` skips the resource module.
The caller then returns null for its native outputs.

GCP callers use the same label module through `naming_context`.
Fabric's native `context` input remains available.
The root supplies the product, environment, region code, project discriminator and labels.
Each common template supplies its component name where needed.
GCP names and labels follow resource-specific constraints.
Explicit DNS domains and reserved database names stay literal.

Oracle also supplies `naming_context`.
Its callers generate names for individual resources.
They supply default free-form tags for collection modules.
They retain native collection keys, explicit names, DNS domains and repository paths.
OCI limits free-form tags to ten per resource.
Governed `defined_tags` remain separate.

### Metadata and dependency paths

| Metadata | Purpose |
| --- | --- |
| `cloud.hcl` | Cross-cloud dependency path anchor |
| `account.hcl` | AWS account/profile |
| `subscription.hcl` | Azure subscription/tenant |
| `project.hcl` | GCP project identity and optional service account impersonation |
| `tenancy.hcl` | OCI tenancy identity, local profile, authentication mode and home region |
| `compartment.hcl` | OCI compartment identity and ownership scope |
| `region.hcl` | Deployment region and regional settings |
| `product.hcl` | Product namespace and tags or labels |
| `environment.hcl` | Environment identity and local scope guidance |

Cross-cloud dependency paths use `dirname(find_in_parent_folders("cloud.hcl"))` as their base.
Within a cloud, anchor each target to `root.hcl`, `region.hcl`, `product.hcl` or `environment.hcl`.
Use the scope that owns the target.
Use one explicit target for each dependency.
Do not nest `dirname` calls.
Do not use conditional fallback targets.

## Shared Scopes

All four cloud layouts support two shared scopes.
The example below uses AWS's `accounts/<account>/` layout.
Azure uses `subscriptions/<subscription>/` in its place.
GCP uses `projects/<project>/`.
Oracle uses `tenancies/<tenancy>/compartments/<compartment>/`.

```text
accounts/<account>/<region>/
├── region.hcl
├── _global/                        # Shared across products in this account and region
│   ├── product.hcl                 # Regional platform namespace and tags
│   ├── environment.hcl
│   └── <domain>/<component>/
└── <product>/
    ├── product.hcl
    ├── shared/                     # Shared across this product's environments
    │   ├── environment.hcl
    │   └── <domain>/<component>/
    └── <environment>/              # Environment-specific resources
        ├── environment.hcl
        └── <domain>/<component>/
```

Use regional `_global` when consumers span products.
Use product `shared` when consumers span that product's environments.
`_global` exists only at the regional level.
Both shared scopes retain `environment = "shared"` in their metadata.

Choose the owning account first.
The shared account owns central networking, DNS, registries and platform services.
Workload accounts consume those services.
The shared account keeps public hosted zones in regional `_global`.
It keeps its other central services in product `shared`.

Use management accounts, subscriptions, projects, tenancies and management compartments only for security and billing.
They never host application workloads or shared platform services.
The workload networking baseline excludes them.

See [ownership.md](ownership.md) for resource-specific placement rules.
Scope summaries also appear in the relevant `environment.hcl` files.
Each component has its own state.
Moving a component's directory changes its state key.
Migrate state when you move an existing deployment's directory.

GCP project-global resources have one owning unit in a selected home region.
Project creation and project IAM belong in that region's `_global`.
Product-wide secrets and certificates belong in product `shared`.
Do not duplicate these units across regions.
The example regions are `europe-west2` and `us-east4`.

Oracle regional `_global` spans products within its compartment.
Product `shared` spans that product's environments.
Tenancy-wide IAM and governance have one owner in the home region.
The shared tenancy owns central networking, public DNS, registries and shared platform services.
Compartment placement does not change the owning tenancy.
Choose the composite networking template or standalone VCN/subnet/DRG templates for each resource.
Give each resource one state owner.

### Networking baseline

The baseline has configured unit inputs for shared, preprod and production networks.
The shared identity owns the site-to-site IPsec VPN.
Each VPN connection uses two BGP tunnels.
Shared networks and the VPN can reach workload networks.
Workload networks have routes back to shared networks and the VPN.
Workload networks have no routes to each other.

| Cloud | Routing |
| --- | --- |
| AWS | Automatic TGW propagation with VPC subnet route allowlists |
| Azure | Virtual WAN route tables |
| GCP | Separate NCC `STAR` hub for each regional stack |
| Oracle | Automatic DRG routing with VCN subnet route allowlists |

Each cloud has independent UK and US networking stacks.
Each stack has its own hub and regional networks.
Each stack has its own VPN gateway and tunnels.
The baseline has no routes between regions.
Shared and VPN access stays within the selected region.
Configure cross-cloud connectivity as a separate integration.

Example address plans and external peer settings appear in the shared identity's `region.hcl`.

| Region | Example peer IP | Example peer CIDR |
| --- | --- | --- |
| UK | `203.0.113.10` | `172.20.0.0/24` |
| US | `203.0.113.20` | `172.21.0.0/24` |

Replace each region's peer settings before deployment.
Configure each external gateway with its own tunnels.
Use only that region's cloud prefixes.
Azure reads separate keys from `AZURE_VPN_SHARED_KEY_UKSOUTH` and `AZURE_VPN_SHARED_KEY_EASTUS`.
Configure cloud identities, state storage and cross-identity permissions too.
See [ownership.md](ownership.md#networking-and-isolation) for ownership, routing and prerequisite details.

### Multicloud connectivity

Place multicloud connectivity in the central shared account, subscription or project.
Use product `shared/network/`.
The templates cover AWS Interconnect – multicloud, Azure Multicloud Interconnect and GCP Partner Cross-Cloud Interconnect.
Each endpoint has its own state and naming context.
Exchange activation keys between clouds before deployment.
Select supported region pairs and bandwidth before deployment.
Azure's initial preview example uses `eastus` at 1 Gbps.

AWS uses `AWS::Interconnect::Connection` through the existing AWS provider's CloudFormation stack support.
The attachment uses an existing Direct Connect gateway.
It does not order a Direct Connect circuit.
Azure uses the native `MultiCloud` SKU through AzAPI.
GCP uses the Google Beta transport resource.
That resource uses either VPC peering or an existing NCC hub.
Existing gateways, transit associations and workload routes remain separate resources.

Activation keys are sensitive inputs/outputs.
Terraform stores them in protected state.
Retrieve AWS-generated keys through the local Interconnect CLI/API.

Azure targets the published `2025-09-01` API.
The module disables AzAPI's older embedded schema check for this resource.
Azure still validates requests.
The preview resource's request shape follows Microsoft's official Multicloud examples.

## Terraform state storage

### Current setup: storage per cloud

This setup uses separate state storage for each cloud provider.
Each Terragrunt deployment unit has its own state file.
Units in the same cloud share that cloud's backend storage.

```mermaid
flowchart TD
  awsBucket["AWS S3 state bucket"] --> awsStates["Separate AWS state per unit"]
  azureContainer["Azure Storage state container"] --> azureStates["Separate Azure state per unit"]
  gcpBucket["GCP GCS state bucket"] --> gcpStates["Separate GCP state per unit"]
  oracleBucket["Oracle Object Storage state bucket"] --> oracleStates["Separate Oracle state per unit"]
```

### Recommended for true multi-cloud setups: central storage

For true multi-cloud setups, we recommend central state storage in the main preferred cloud provider.
This gives the platform team one place to manage state storage.
Keep a separate state file for each deployment unit.
Use unique cloud and unit paths within that storage.

The example below uses one central S3 bucket.
Choose the equivalent backend in your preferred cloud provider when appropriate.

```mermaid
flowchart TD
  bucket["One central S3 state bucket"]
  bucket --> aws["aws/.../unit/terraform.tfstate"]
  bucket --> azure["azure/.../unit/terraform.tfstate"]
  bucket --> gcp["gcp/.../unit/terraform.tfstate"]
  bucket --> oracle["oracle/.../unit/terraform.tfstate"]
```

To use central storage, update the backend configuration in each cloud's `root.hcl`.
Each Terraform run needs access to the central backend and its deployment cloud.
Keep backend authentication separate from resource provider configuration.
Migrate existing state when changing backends.

## Shared Providers

### AWS

[AWS `root.hcl`](terragrunt/aws/root.hcl) generates two provider configurations for each AWS deployment:

| Provider | Account selection | Region |
| --- | --- | --- |
| `aws` | Current deployment's `account.hcl` | Current deployment region |
| `aws.shared` | `terragrunt/aws/accounts/shared-account/account.hcl` | Current deployment region |

Configure account access in one place.
This keeps modules reusable across organizations.
Changing the shared account's profile in its metadata updates every consumer.
Modules use `provider = aws.shared` for shared-account resources.

EKS ExternalDNS uses the alias for shared-account IAM roles and policies.
RDS and API Gateway use it for shared DNS.
ACM creates certificates in the workload account.
It creates their public DNS validation records in the shared account.
Future modules can use the same provider contract.

Reusable child modules declare `configuration_aliases = [aws.shared]`.
Callers pass the alias through their `providers` map.
Configure IAM permissions and cross-account trust explicitly.
This includes the roles that workloads assume at runtime.

### Azure

[Azure `root.hcl`](terragrunt/azure/root.hcl) generates default `azurerm` and `azapi` providers for the current subscription.
It also generates `azurerm.shared` and `azapi.shared` from `subscriptions/shared-subscription/subscription.hcl`.
Authentication uses the local Azure CLI session.
Azure state uses an existing Storage container in the shared subscription.
Each deployment unit has a separate state key.

### GCP

[GCP `root.hcl`](terragrunt/gcp/root.hcl) generates default `google` and `google-beta` providers for the current project.
It also generates `google.shared` and `google-beta.shared` from `projects/shared-project/project.hcl`.
Authentication uses local Application Default Credentials.
You can configure impersonation of an existing service account in `project.hcl`.
Child modules must accept aliases for shared-project resources.
Callers must pass those aliases explicitly.

GCP state uses an existing GCS bucket.
The shared project's `project.hcl` names that bucket.
Each deployment unit has a unique state prefix.
The configuration disables bucket creation.
Create the bucket separately before initialization.
The shared project's optional service account also supplies backend impersonation.

### Oracle

[Oracle `root.hcl`](terragrunt/oracle/root.hcl) generates `oci` for the current tenancy and region.
It also generates `oci.shared` with the shared tenancy's profile.
These are the only two generated OCI configurations.
Authentication uses existing local OCI profiles.
The default authentication mode is `SecurityToken`.
Each unit manages its selected region.
The configuration binds upstream aliases to the standard provider internally.

IAM-enabled Vaults, Autonomous Database and Service Connector configurations run in the tenancy home region.
Regional vaults and databases can use existing IAM permissions.
The Service Connector module rejects bundled replica-bucket creation.
Place destination buckets in their own regional units.

Oracle requires Terraform 1.12.2 or later.
It uses the native `oci` backend with locking.
Each deployment unit has a unique state key.
The bucket, Object Storage namespace, region and profile come from `tenancies/shared-tenancy/tenancy.hcl`.
Create the bucket before initialization.
Configure compartment OCIDs and tenancy-specific availability-domain names before planning.
Compartment creation has one owning unit in the home region.
Other units consume the OCID from `compartment.hcl`.

### Deployment inputs

Networking baseline units have configured `inputs`.
They inherit reusable `_envcommon` templates.
Select those units and their dependencies when you deploy the baseline.
Other catalog units retain `inputs = {}`.
Configure those units before use.
Set the required cloud identities and deployment settings for your organization.
Optional common inputs appear as comments with their module defaults.
Replace cloud identities before planning or initializing state.
Replace shared state storage settings and external VPN settings too.

## Contributing

Pull requests are welcome. Describe what changes and how you verified it. [Browse pull requests and start a new one](https://github.com/BradleyDavel/foundations-terragrunt/pulls).
