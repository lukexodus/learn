## Infrastructure as Code (Terraform)


### Scope and Learning Objectives

Infrastructure as Code (IaC) describes infrastructure in version-controlled text files, and a tool reconciles real infrastructure to match them. Terraform is a declarative IaC tool. You write the **desired state** in HashiCorp Configuration Language (HCL). Terraform computes the difference from the **recorded state** and calls provider APIs to close that gap.

For robotics and automation, Terraform manages the **cloud control plane** of a fleet:

- device registries and identity
- messaging rules
- firmware artifact storage
- container registries
- networking
- IAM
- monitoring

It does not manage the robot's own operating system or runtime. That is the job of on-device agents and OTA tooling.

After this topic you should be able to:

- Explain Terraform's execution model, including the dependency graph, state, and plan/apply.
- Structure a multi-environment fleet repository with reusable modules.
- Configure a remote backend with locking, and keep secrets out of state.
- Model device registry resources (things, groups, policies, provisioning templates) for a robot fleet.
- Test, review, and deploy infrastructure changes through CI/CD with drift detection.
- Judge where Terraform stops and device-side or OTA tooling begins.

### Why IaC Matters for Fleet Operations

| Fleet problem | IaC response |
| --- | --- |
| Staging and production diverge silently | Same modules, different variable files |
| "Who changed the IoT policy?" | Every change is a reviewed commit and a plan |
| Slow, error-prone environment rebuilds | `terraform apply` from a clean account or region |
| Site or region expansion | Instantiate the module again with new inputs |
| Compliance evidence | Plans, state history, and code review form an audit trail |
| Disaster recovery | The control plane is reproducible from the repository |

**Key Points**

- IaC turns infrastructure changes into reviewable diffs, which suits fleets where a bad IoT policy or a deleted bucket affects physical machines.
- Idempotence is the core property. Applying the same configuration twice should produce no second change.
- Terraform reconciles **cloud resources**. Fleet-wide behavior changes on robots (software rollouts) usually run through an OTA mechanism whose pipes Terraform provisions.

### Core Concepts

| Concept | Meaning | Fleet example |
| --- | --- | --- |
| **Provider** | Plugin that talks to an API | `hashicorp/aws` |
| **Resource** | Managed object with a lifecycle (create, update, delete) | `aws_iot_thing_group` |
| **Data source** | Read-only lookup of existing objects | `aws_caller_identity` |
| **Variable** | Input to a module | `robot_groups` |
| **Local** | Named expression inside a module | `local.name` |
| **Output** | Value exposed to callers or CLI | Firmware bucket name |
| **Module** | Reusable group of resources with inputs and outputs | `fleet-core` |
| **State** | Mapping between configuration addresses and real object IDs and attributes | `terraform.tfstate` in S3 |
| **Backend** | Where state is stored and how it is locked | S3 with lockfile |
| **Plan** | Computed set of actions (create, update, replace, destroy) | PR review artifact |
| **Workspace** | Multiple state instances for one configuration | Rarely ideal for environments (see below) |

#### Declarative vs. Imperative

An imperative script says *how*: create the bucket, then attach the policy. A declarative configuration says *what should exist*: a bucket with these properties. Terraform infers ordering from references between resources, which form a directed acyclic graph (DAG). Resources with no dependency between them are applied in parallel, 10 at a time by default (`-parallelism`).

### Execution Model

The standard lifecycle is `init`, then `validate`, then `plan`, then `apply`, and optionally `destroy`.

```mermaid
flowchart TD
    A[Edit .tf files] --> B[terraform init<br/>install providers, configure backend]
    B --> C[terraform fmt / validate]
    C --> D[terraform plan<br/>refresh state, diff against config]
    D --> E{Review plan}
    E -- rejected --> A
    E -- approved --> F[terraform apply<br/>acquire state lock]
    F --> G[Provider API calls<br/>in dependency order]
    G --> H[Write new state<br/>release lock]
    H --> I[Scheduled drift check<br/>plan -detailed-exitcode]
    I -- drift found --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 390" width="100%" role="img" aria-label="Fleet infrastructure control plane managed by Terraform">
<rect width="780" height="390" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Fleet Infrastructure Control Plane (svg_diagram)</text>
<rect x="20" y="60" width="160" height="70" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="100" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Git Repository</text>
<text x="100" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">modules/ + envs/</text>
<rect x="220" y="60" width="160" height="70" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="300" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">CI/CD Runner</text>
<text x="300" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">fmt, validate, plan, apply</text>
<rect x="420" y="60" width="160" height="70" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="500" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Terraform Core</text>
<text x="500" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">+ provider plugins</text>
<rect x="620" y="60" width="140" height="70" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="690" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Cloud APIs</text>
<text x="690" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">IoT Core, S3, ECR, IAM</text>
<line x1="180" y1="95" x2="218" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#tfarrow)" />
<line x1="380" y1="95" x2="418" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#tfarrow)" />
<line x1="580" y1="95" x2="618" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#tfarrow)" />
<rect x="220" y="180" width="160" height="60" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="300" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Policy and Scans</text>
<text x="300" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">trivy, checkov, OPA</text>
<line x1="300" y1="130" x2="300" y2="178" stroke="#334155" stroke-width="2" marker-end="url(#tfarrow)" />
<rect x="420" y="180" width="160" height="60" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="500" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Remote State</text>
<text x="500" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">S3 + lockfile, versioned</text>
<line x1="500" y1="130" x2="500" y2="178" stroke="#334155" stroke-width="2" marker-start="url(#tfarrow)" marker-end="url(#tfarrow)" />
<rect x="600" y="290" width="160" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="680" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Robot Fleet</text>
<text x="680" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">MQTT/TLS, OTA Jobs</text>
<line x1="690" y1="130" x2="690" y2="288" stroke="#334155" stroke-width="2" marker-start="url(#tfarrow)" marker-end="url(#tfarrow)" />
<text x="700" y="215" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">devices authenticate</text>
<text x="700" y="231" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">with X.509 identity</text>
<text x="20" y="375" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Terraform manages the cloud control plane; devices are managed by their own agents and OTA tooling.</text>
</svg>

### Tooling and Version Landscape

Terraform has evolved quickly. The facts below were checked against current sources, and the Verification Notes section lists what was not.

- Terraform added ephemeral resource blocks in 1.10 (November 2024) and write-only arguments in 1.11 (February 2025), which let a provider use a secret during an operation without Terraform storing it. [scalr](https://scalr.com/learning-center/secrets-in-terraform-state)
- Terraform 1.14.0 (released November 19, 2025) added the `terraform query` command, list resources for querying existing infrastructure, and a top-level `action` block for provider-defined operations outside the normal create/read/update/delete model. [github](https://github.com/ppat/coder/pull/713)
- Provider compatibility matrices already list a Terraform 1.15 line. [Unverified] The specific 1.15 feature set was not checked, so read the official release notes before relying on it. [github](https://github.com/alekc/terraform-provider-kubectl)
- Terraform is distributed under the Business Source License (BUSL 1.1) since v1.6. **OpenTofu** is the Linux Foundation fork under MPL 2.0. OpenTofu shipped its own ephemeral resources and write-only attributes in 1.11 (December 2025), after introducing state encryption in 1.7. The two tools share most HCL syntax but are diverging, so check feature parity before mixing them. [scalr](https://scalr.com/learning-center/secrets-in-terraform-state)

#### Terraform Compared with Neighboring Tools

| Tool | Layer | Typical fleet role |
| --- | --- | --- |
| Terraform / OpenTofu | Cloud and SaaS control plane | IoT registry, buckets, IAM, networks |
| CloudFormation / CDK | AWS-only control plane | Same layer, AWS-native, no external state file |
| Pulumi | Control plane in general-purpose languages | Same layer, code instead of HCL |
| Ansible / cloud-init / Nix | Host configuration | Robot or edge host setup |
| Kubernetes manifests / Helm / GitOps | Workloads on clusters | Fleet backend services |
| Device agents (for example IoT Jobs, Greengrass, balena) | On-device lifecycle | OTA rollout to robots |

### Repository Layout

```text
robot-fleet-infra/
├── modules/
│   ├── fleet-core/            # reusable: registry, policies, firmware bucket
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── versions.tf
│   │   └── tests/
│   │       └── fleet_core.tftest.hcl
│   └── observability/
├── envs/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── backend.hcl        # partial backend config
│   │   └── terraform.tfvars
│   ├── staging/
│   └── prod/
├── bootstrap/                 # creates the state bucket itself
├── .github/workflows/terraform.yml
├── .terraform-version
└── .tflint.hcl
```

**Key Points**

- Prefer **one directory per environment** with its own state over Terraform workspaces for dev/staging/prod. Separate directories allow different backends, credentials, provider versions, and approval rules.
- Commit `.terraform.lock.hcl` so provider versions and checksums stay reproducible.
- Never commit `.terraform/`, `*.tfstate`, `*.tfplan`, or secret `*.tfvars` files.

### Authoring Configuration: A Worked Example

The example models a robot fleet control plane on AWS. Registry resources such as things, thing types, thing groups, thing group memberships, policies, certificates, principal attachments, provisioning templates, and topic rules have corresponding Terraform resources in the AWS provider. [awsfundamentals](https://awsfundamentals.com/terraform/iot)

#### Module Inputs (`modules/fleet-core/variables.tf`)

**Example**

```hcl
variable "fleet_name" {
  type        = string
  description = "Short fleet identifier used in resource names."
}

variable "environment" {
  type        = string
  description = "Deployment environment."

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "region" {
  type        = string
  description = "AWS region, used to build IoT resource ARNs."
}

variable "robot_groups" {
  description = "Logical robot groups (by site, hardware revision, or rollout ring)."
  type = map(object({
    firmware_channel = string
    attributes       = optional(map(string), {})
  }))
}

variable "onboarding_group" {
  type        = string
  description = "Key of robot_groups that newly provisioned robots join."
}
```

#### Module Resources (`modules/fleet-core/main.tf`)

```hcl
data "aws_caller_identity" "current" {}

locals {
  name       = "${var.fleet_name}-${var.environment}"
  arn_prefix = "arn:aws:iot:${var.region}:${data.aws_caller_identity.current.account_id}"
}

resource "aws_iot_thing_type" "robot" {
  name = "${local.name}-robot"

  properties {
    description           = "Mobile robot platform"
    searchable_attributes = ["site", "hw_rev"]
  }
}

resource "aws_iot_thing_group" "this" {
  for_each = var.robot_groups
  name     = "${local.name}-${each.key}"

  properties {
    attribute_payload {
      attributes = merge(each.value.attributes, {
        firmware_channel = each.value.firmware_channel
      })
    }
  }
}

# Thing policy variables scope each robot to its own topics.
resource "aws_iot_policy" "robot" {
  name = "${local.name}-robot"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["iot:Connect"]
        Resource = ["${local.arn_prefix}:client/$${iot:Connection.Thing.ThingName}"]
      },
      {
        Effect = "Allow"
        Action = ["iot:Publish", "iot:Receive"]
        Resource = [
          "${local.arn_prefix}:topic/fleet/$${iot:Connection.Thing.ThingName}/*",
          "${local.arn_prefix}:topic/$aws/things/$${iot:Connection.Thing.ThingName}/jobs/*"
        ]
      },
      {
        Effect = "Allow"
        Action = ["iot:Subscribe"]
        Resource = [
          "${local.arn_prefix}:topicfilter/fleet/$${iot:Connection.Thing.ThingName}/*",
          "${local.arn_prefix}:topicfilter/$aws/things/$${iot:Connection.Thing.ThingName}/jobs/*"
        ]
      }
    ]
  })
}

resource "aws_s3_bucket" "firmware" {
  bucket = "${local.name}-firmware-artifacts"

  lifecycle {
    prevent_destroy = true # a plan that would delete this bucket fails
  }
}

resource "aws_s3_bucket_versioning" "firmware" {
  bucket = aws_s3_bucket.firmware.id

  versioning_configuration {
    status = "Enabled" # keeps rollback targets available
  }
}

resource "aws_s3_bucket_public_access_block" "firmware" {
  bucket                  = aws_s3_bucket.firmware.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "firmware" {
  bucket = aws_s3_bucket.firmware.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
  }
}

check "firmware_versioning_enabled" {
  assert {
    condition     = aws_s3_bucket_versioning.firmware.versioning_configuration[0].status == "Enabled"
    error_message = "Firmware bucket versioning must stay enabled so rollbacks remain possible."
  }
}
```

**Key Points**

- In HCL strings, `${...}` is interpolation. To emit a literal IoT policy variable, escape it as `$${iot:Connection.Thing.ThingName}`.
- `prevent_destroy` only blocks plans that would destroy the resource. Removing the resource block from configuration also removes the guard.
- `check` blocks report warnings after plan and apply without failing the run. Use `precondition` and `postcondition` inside `lifecycle` when a violation must stop the run.

#### Fleet Onboarding with a Provisioning Template

Registering every robot as a Terraform resource scales poorly. A **provisioning template** lets a robot register itself on first boot. Each robot presents a shared *claim certificate* that is permitted only to call the provisioning API. The service then creates the robot's thing, issues a unique certificate, and attaches the policy.

```hcl
data "aws_iam_policy_document" "iot_assume" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["iot.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "provisioning" {
  name               = "${local.name}-provisioning"
  assume_role_policy = data.aws_iam_policy_document.iot_assume.json
}

resource "aws_iam_role_policy_attachment" "provisioning" {
  role       = aws_iam_role.provisioning.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSIoTThingsRegistration"
}

resource "aws_iot_provisioning_template" "robot" {
  name                  = "${local.name}-claim"
  description           = "Fleet provisioning via claim certificate"
  enabled               = true
  provisioning_role_arn = aws_iam_role.provisioning.arn

  template_body = jsonencode({
    Parameters = {
      SerialNumber = { Type = "String" }
    }
    Resources = {
      thing = {
        Type = "AWS::IoT::Thing"
        Properties = {
          ThingName     = { Ref = "SerialNumber" }
          ThingTypeName = aws_iot_thing_type.robot.name
          ThingGroups   = [aws_iot_thing_group.this[var.onboarding_group].name]
        }
      }
      certificate = {
        Type = "AWS::IoT::Certificate"
        Properties = {
          CertificateId = { Ref = "AWS::IoT::Certificate::Id" }
          Status        = "Active"
        }
      }
      policy = {
        Type = "AWS::IoT::Policy"
        Properties = {
          PolicyName = aws_iot_policy.robot.name
        }
      }
    }
  })
}
```

[Unverified] The `template_body` schema and the managed policy name are defined by AWS IoT, not Terraform, and were not re-checked against live AWS documentation in this session. Validate them in a sandbox account.

#### Module Outputs (`modules/fleet-core/outputs.tf`)

```hcl
output "thing_group_arns" {
  description = "ARNs of robot groups keyed by group name."
  value       = { for k, g in aws_iot_thing_group.this : k => g.arn }
}

output "firmware_bucket" {
  description = "Bucket that stores OTA firmware artifacts."
  value       = aws_s3_bucket.firmware.bucket
}
```

#### Root Configuration (`envs/prod/main.tf`)

```hcl
terraform {
  required_version = ">= 1.11.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {} # values supplied via -backend-config=backend.hcl
}

variable "aws_region" {
  type    = string
  default = "ap-southeast-1"
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "robot-fleet"
      Environment = "prod"
      ManagedBy   = "terraform"
    }
  }
}

module "fleet" {
  source           = "../../modules/fleet-core"
  fleet_name       = "amr"
  environment      = "prod"
  region           = var.aws_region
  onboarding_group = "warehouse-a"

  robot_groups = {
    "warehouse-a" = { firmware_channel = "stable" }
    "pilot-site"  = { firmware_channel = "beta", attributes = { site = "pilot" } }
  }
}
```

**Output** (abridged, illustrative `terraform plan`)

```text
Terraform will perform the following actions:

  # module.fleet.aws_iot_thing_group.this["pilot-site"] will be created
  + resource "aws_iot_thing_group" "this" {
      + arn  = (known after apply)
      + id   = (known after apply)
      + name = "amr-prod-pilot-site"
      ...
    }

  # (other resources omitted)

Plan: 11 to add, 0 to change, 0 to destroy.
```

#### Driving `for_each` from a Fleet Manifest

Keeping groups in data files lets non-Terraform authors edit the fleet topology without touching HCL:

```yaml
# fleet.yaml
groups:
  warehouse-a:
    firmware_channel: stable
  pilot-site:
    firmware_channel: beta
    attributes:
      site: pilot
```

```hcl
locals {
  fleet = yamldecode(file("${path.module}/fleet.yaml"))
}

module "fleet" {
  source           = "../../modules/fleet-core"
  # ...other inputs...
  robot_groups     = local.fleet.groups
}
```

`for_each` keys must be known at plan time. Keys derived from values only known after apply (for example generated IDs) cause a plan error. Use stable, human-chosen keys.

### State Management and Backends

State maps configuration addresses to real object IDs and attributes. It is also how Terraform detects drift, orders deletions, and avoids recreating resources. Treat state as sensitive: it can hold secrets, certificate private keys, and connection strings.

#### Remote State on S3 with Native Locking

Without locking, two concurrent applies can corrupt state. The S3 backend supports opt-in locking either through S3 (`use_lockfile`) or DynamoDB, and DynamoDB-based locking is deprecated and slated for removal in a future minor version. One community source states that a DynamoDB table is no longer needed from Terraform 1.10 onward. [hashicorp](https://developer.hashicorp.com/Terraform/language/settings/backends/s3)[notion](https://cobalt-samba-401.notion.site/IMPORTANT-Deprecation-of-DynamoDB-Table-for-State-Locking-860e70cf2a8e826a8043013566bab341)

```hcl
# envs/prod/backend.hcl
bucket       = "example-org-tfstate-prod"
key          = "robot-fleet/prod/terraform.tfstate"
region       = "ap-southeast-1"
encrypt      = true
use_lockfile = true
```

```bash
terraform init -backend-config=backend.hcl
# Migrating an existing DynamoDB-locked backend:
terraform init -reconfigure -backend-config=backend.hcl
```

IAM notes for the CI role. With `use_lockfile`, the role needs get and put permissions on the lock object. Delete permission is not required on the state file itself. The lock object (the state key with a `.tflock` suffix) is created and removed on every operation, so grant it delete rights. [hashicorp](https://developer.hashicorp.com/terraform/language/backend/s3)

Backend blocks cannot reference variables. Pass environment-specific values with partial configuration (`-backend-config`) as above.

#### Bootstrapping the State Bucket

The state bucket cannot be created by the configuration that stores its state in that bucket. Use a small `bootstrap/` configuration that:

1. Starts with local state.
2. Creates the bucket with versioning, encryption, public access block, and a restrictive bucket policy.
3. Optionally migrates its own state into the new bucket with `terraform init -migrate-state`.

#### State Operations

| Task | Command or block |
| --- | --- |
| List tracked objects | `terraform state list` |
| Inspect one object | `terraform state show ADDRESS` |
| Rename or move an address | `moved { from = ... to = ... }` (reviewable in plan) |
| Adopt an existing cloud object | `import { to = ... id = "..." }` |
| Stop managing without destroying | `removed { from = ... lifecycle { destroy = false } }` |
| Force replace one object | `terraform apply -replace=ADDRESS` |
| Imperative edits | `terraform state mv` / `rm` (last resort, not reviewed in a plan) |

**Example**

```hcl
# Refactor: a standalone group became a for_each instance.
moved {
  from = aws_iot_thing_group.warehouse
  to   = aws_iot_thing_group.this["warehouse-a"]
}

# Adopt a hand-created policy into Terraform.
import {
  to = aws_iot_policy.robot
  id = "amr-prod-robot"
}
```

Prefer declarative `moved`, `import`, and `removed` blocks to CLI state surgery, because they appear in plans and code review.

#### Workspaces vs. Directories

| Approach | Strength | Weakness |
| --- | --- | --- |
| Directory per environment | Independent backends, credentials, and approvals | Some duplicated root code |
| Workspaces | Same code, many states | Same backend and credentials. Easy to apply to the wrong workspace |

### Secrets and Sensitive Data

Terraform state is plaintext JSON, apart from backend-level encryption at rest. Marking a variable `sensitive = true` hides it from CLI output but does **not** keep it out of state.

#### Ephemeral Values and Write-Only Arguments

Ephemeral resources are never stored in state or plan files. Write-only arguments extend this to managed resources by accepting values that can be written but not read back, so they are also absent from plan and state. HashiCorp's documentation illustrates the pattern with the `aws_db_instance` write-only `password_wo` argument and an ephemeral `aws_secretsmanager_secret_version`. [hashicorp](https://www.hashicorp.com/blog/terraform-1-11-ephemeral-values-managed-resources-write-only-arguments)[hashicorp](https://developer.hashicorp.com/terraform/language/resources/ephemeral)

**Example** (telemetry database for fleet data)

```hcl
ephemeral "random_password" "telemetry_db" {
  length = 24
}

resource "aws_secretsmanager_secret" "telemetry_db" {
  name = "amr-prod/telemetry-db"
}

resource "aws_secretsmanager_secret_version" "telemetry_db" {
  secret_id                = aws_secretsmanager_secret.telemetry_db.id
  secret_string_wo         = ephemeral.random_password.telemetry_db.result
  secret_string_wo_version = 1
}

resource "aws_db_instance" "telemetry" {
  identifier          = "amr-prod-telemetry"
  engine              = "postgres"
  instance_class      = "db.t4g.medium"
  allocated_storage   = 50
  username            = "fleet_admin"
  password_wo         = ephemeral.random_password.telemetry_db.result
  password_wo_version = 1 # increment to rotate
}
```

**Key Points**

- Write-only arguments have no stored value, so Terraform cannot detect a changed secret. A companion `*_wo_version` argument that you increment triggers the update.
- Support is per resource and per provider version. Check the provider documentation for each write-only argument you plan to use.
- A regular data source still persists what it reads. One third-party security guide notes that reading a Secrets Manager value through the ordinary data source writes the secret string into state even when the consuming argument is write-only. Use the `ephemeral` form of the lookup. [github](https://aws-samples.github.io/sample-apex-skills/docs/skills/general/terraform-skill/references/security-compliance)
- Ephemeral variables (`ephemeral = true`) let CI inject secrets without state storage. Ephemeral outputs pass them between modules.

#### Device Identity and Private Keys

A device's X.509 private key is the most sensitive artifact in a fleet. A HashiCorp community thread reports that `aws_iot_certificate` stores the generated private key in plaintext in the state file. [Unverified] against the provider's reference page, but consistent with how sensitive attributes are stored. Safer options, in rough order of preference: [hashicorp](https://discuss.hashicorp.com/t/secure-aws-iot-certificate-handling/75258)

1. **Fleet provisioning** with a claim certificate (shown above), so Terraform never sees per-device keys.
2. **CSR-based registration.** `aws_iot_certificate` accepts a `csr` argument, so the key pair is generated on the device or in an HSM or secure element and only the public request reaches Terraform. [go](https://pkg.go.dev/github.com/cdktf/cdktf-provider-aws-go/aws/v10/iotcertificate)
3. Generate certificates outside Terraform (provisioning service, factory line) and let Terraform manage only policies and registry structure.

### Safe Change Management

#### Lifecycle Controls

```hcl
resource "aws_iot_thing_group" "critical" {
  name = "amr-prod-critical"

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [properties[0].attribute_payload[0].attributes["owner"]]
  }
}
```

| Setting | Use |
| --- | --- |
| `prevent_destroy` | Guard stateful or identity resources |
| `create_before_destroy` | Replace without a gap (certificates, load balancers) |
| `ignore_changes` | Tolerate attributes edited by other systems |
| `replace_triggered_by` | Force replacement when another resource changes |
| `precondition` / `postcondition` | Fail with a clear message when assumptions break |

`ignore_changes` hides drift. Use it narrowly, and document why.

#### Plan Review Discipline

- Read replacement markers (`-/+`) and `forces replacement` annotations first. They indicate downtime or data loss.
- Save the reviewed plan (`terraform plan -out=tfplan`) and apply that file, so what was reviewed is what runs.
- Saved plans can contain sensitive values. Store them as protected CI artifacts.
- Avoid `-target` as a routine workflow. It skips dependency analysis and leaves state partially reconciled.

### Testing and Validation

| Layer | Tool | Catches |
| --- | --- | --- |
| Formatting | `terraform fmt -check -recursive` | Style drift |
| Syntax and types | `terraform validate` | Invalid references, wrong types |
| Linting | TFLint with the AWS ruleset | Invalid instance types, deprecated arguments |
| Security scanning | Trivy (`trivy config .`) or Checkov | Public buckets, wildcard IAM |
| Policy as code | OPA/Conftest on `terraform show -json` output | Org rules (tags, regions) |
| Unit-style tests | `terraform test` with `mock_provider` | Module logic without cloud calls |
| Integration tests | Apply into a sandbox account, then destroy | Real provider behavior |

**Example** (`modules/fleet-core/tests/fleet_core.tftest.hcl`)

```hcl
mock_provider "aws" {}

variables {
  fleet_name       = "amr"
  environment      = "dev"
  region           = "ap-southeast-1"
  onboarding_group = "site-a"
  robot_groups = {
    "site-a" = { firmware_channel = "stable" }
  }
}

run "one_thing_group_per_robot_group" {
  command = plan

  assert {
    condition     = length(aws_iot_thing_group.this) == 1
    error_message = "Expected exactly one thing group for one robot group."
  }
}

run "rejects_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}
```

Run with `terraform test` from the module directory. Mock providers synthesize computed values, so they verify your logic and wiring, not real cloud behavior.

### CI/CD Pipeline

Typical flow: pull request runs `fmt`, `validate`, scans, and `plan` and posts the plan. A merge to `main` runs an approval-gated `apply`.

**Example** (GitHub Actions, abridged)

```yaml
name: terraform
on:
  pull_request:
    paths: ["modules/**", "envs/**"]
  push:
    branches: [main]

permissions:
  id-token: write      # OIDC to cloud, no long-lived keys
  contents: read
  pull-requests: write

jobs:
  plan:
    if: github.event_name == 'pull_request'
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: envs/prod
    steps:
      - uses: actions/checkout@v4
      - uses: hashicorp/setup-terraform@v4
        with:
          terraform_version: "1.14.3"
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::<ACCOUNT_ID>:role/terraform-plan
          aws-region: ap-southeast-1
      - run: terraform fmt -check -recursive
      - run: terraform init -backend-config=backend.hcl -input=false
      - run: terraform validate
      - run: terraform plan -input=false -lock-timeout=5m -out=tfplan

  apply:
    if: github.event_name == 'push'
    runs-on: ubuntu-latest
    environment: production      # required reviewers gate this job
    defaults:
      run:
        working-directory: envs/prod
    steps:
      - uses: actions/checkout@v4
      - uses: hashicorp/setup-terraform@v4
        with:
          terraform_version: "1.14.3"
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::<ACCOUNT_ID>:role/terraform-apply
          aws-region: ap-southeast-1
      - run: terraform init -backend-config=backend.hcl -input=false
      - run: terraform apply -input=false -auto-approve
```

Notes on this pipeline:

- The `setup-terraform` action has a 4.x major line (4.0.1 dated May 12, 2026). Pin actions to a major version at minimum, and to a commit SHA for stricter supply-chain control. Re-check the current majors of all actions before copying. [github](https://github.com/PythonistaMX/terraform-py271/pull/2)
- Use separate roles for plan (read-mostly) and apply (write). Scope the OIDC trust policy to the repository and branch.
- Re-planning inside the apply job means the applied plan may differ from the reviewed one. To apply exactly what was reviewed, pass the saved plan between jobs as a protected artifact and run `terraform apply tfplan`.
- Terraform Cloud/HCP Terraform, Atlantis, Spacelift, and similar platforms provide managed runs, state, and policy, and are alternatives to hand-built pipelines.

### Drift Detection and Fleet Operations Patterns

#### Drift Detection

Drift is any difference between recorded state and real infrastructure, for example a console edit during an incident. Run a scheduled job:

```bash
terraform plan -detailed-exitcode -input=false -lock=false
# exit 0 = no changes, 1 = error, 2 = changes (drift or pending config)
```

`-lock=false` is acceptable only for a read-only check, and you should still alert when exit code 2 or 1 occurs.

#### Environment Promotion

Version modules with Git tags or a private registry. Pin `dev` to the latest tag and promote the same tag to `staging` and `prod` after validation. Because the same module code runs everywhere, the differences between environments are limited to input values.

#### Rollout Rings with Thing Groups

Thing groups can model rollout rings (`canary`, `early`, `stable`). The Terraform side defines the groups, group attributes, and permissions. Which robots belong to which ring at runtime is better driven by the provisioning flow or an operational API than by editing HCL per robot.

#### Where Terraform Stops: OTA Rollouts

[Inference] Firmware rollouts are one-shot, imperative events with progress tracking, abort criteria, and per-device results. That is a poor fit for declarative convergence, and putting rollout creation in Terraform couples infrastructure changes to release events. A common split is Terraform for the pipes (artifact bucket, signing roles, job permissions, groups, alarms) and a release pipeline calling the device-management API for rollouts. Terraform 1.14's provider-defined `action` block targets imperative operations. [Unverified] whether the AWS provider exposes actions suitable for IoT Jobs, so check the provider documentation before designing around it.

#### Scaling the State

Let $N$ be the number of robots, $k$ the Terraform-managed resources per robot, and $C$ the fixed fleet-level resources:

$$R = C + N\,k$$

Plan time is dominated by refreshing each resource through the provider API. With per-call latency $t_{api}$ and parallelism $p$ (default 10):

$$T_{plan} \approx \frac{R \cdot t_{api}}{p}$$

[Inference] This is a simplified model. It ignores provider-side batching, API throttling, and graph shape, and it has not been benchmarked. It does show why registering every device as individual Terraform resources makes plan time grow linearly with fleet size. Mitigations:

- Use fleet provisioning (self-registration) so $k$ is effectively 0 per robot.
- Split large configurations into several state files (core, per-region, per-site).
- Keep per-device concerns out of Terraform and in a device registry or fleet-management service.

#### The Edge Boundary

Terraform can stand up the services robots talk to. Configuring the robot itself (OS packages, ROS 2 launch files, container runtimes) belongs to tools built for hosts and devices: image builders (Yocto, Nix), container orchestration, configuration management, and OTA agents. Avoid using `local-exec` provisioners or `terraform_data` to reach into devices. They are not idempotent, they are hard to audit, and they put device reachability into your plan path.

### Security and Governance

- **Least privilege.** The CI role needs permissions only for the resource types in that root module. Never run applies with administrator credentials.
- **No long-lived credentials.** Use OIDC federation from CI to cloud roles.
- **State access control.** Restrict read access to state to the same principals who can apply. Enable bucket versioning for recovery and encryption at rest.
- **Module and provider provenance.** Pin versions (`~>` for providers, exact tags for modules), commit the lock file, and review upgrade diffs.
- **Policy gates.** Enforce rules such as mandatory tags, no wildcard IoT policies, and no public buckets with OPA/Conftest, Checkov, or Sentinel before apply.
- **Break-glass process.** Document how to make emergency console changes and how they get reconciled back into code afterward.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Secrets stored in state through ordinary data sources or arguments | Plaintext secrets readable by anyone with state access | Ephemeral resources, write-only arguments, restrict state access |
| One giant state file | Slow plans, large blast radius, lock contention | Split by lifecycle and ownership boundaries |
| Workspaces for prod/non-prod | Wrong-workspace applies | Directory per environment, separate credentials |
| Unpinned providers and modules | Surprise diffs and breaking changes | `required_providers`, lock file, module tags |
| `count` with list indexes | Reordering destroys and recreates resources | `for_each` with stable keys |
| Manual console edits | Drift and failed applies | Scheduled drift plans, restricted console write access |
| `-target` as a habit | Partial, inconsistent state | Fix the dependency or split the configuration |
| Hand-editing state | Corrupted or orphaned resources | `moved`, `import`, `removed` blocks, state backups |
| Per-robot Terraform resources at large $N$ | Long plans, big state | Fleet provisioning, state splitting |
| Mixing Terraform and OpenTofu on one state without testing | Possible feature or format incompatibility | Standardize on one tool per state file |

### Troubleshooting Reference

| Symptom | First checks |
| --- | --- |
| `Error acquiring the state lock` | Another run is active; confirm before `terraform force-unlock LOCK_ID` |
| Plan wants to replace many resources | Look for `forces replacement` attributes, provider upgrade changes, or renamed addresses needing `moved` |
| `Invalid for_each argument` | Keys depend on values unknown until apply; use stable keys |
| Perpetual diff on a field | Provider normalizes values (JSON ordering, case); use `jsonencode` or `ignore_changes` narrowly |
| Provider auth failures in CI | Verify OIDC trust conditions and the assumed role's permissions |
| `Backend configuration changed` | Run `terraform init -reconfigure` or `-migrate-state` depending on intent |

Behavior can vary between Terraform, OpenTofu, and provider versions. When a diagnostic does not match, check the changelog for your pinned versions.

### Hands-On Lab

1. Create `bootstrap/` with a state bucket (versioning, encryption, public access block). Apply it with local state.
2. Create `envs/dev` using the S3 backend with `use_lockfile = true`. Initialize it.
3. Implement `modules/fleet-core` from this document with two robot groups.
4. Add the `.tftest.hcl` file and make `terraform test` pass. Then deliberately break the `environment` validation and confirm the failure.
5. Run `terraform plan`, save the plan, then apply it.
6. Change a thing group's attribute in the cloud console. Run `terraform plan -detailed-exitcode` and observe exit code 2.
7. Refactor one resource into a `for_each` instance using a `moved` block, and confirm the plan shows a move, not a destroy and create.
8. Wire the workflow into CI with OIDC and a protected `production` environment.

### Verification Notes

Items checked against sources during preparation:

- Terraform 1.10 ephemeral resources and 1.11 write-only arguments.
- The `password_wo` and ephemeral Secrets Manager pattern, from HashiCorp documentation.
- S3 backend `use_lockfile` and the DynamoDB locking deprecation.
- Terraform 1.14.0 features (`terraform query`, list resources, `action` blocks).
- The existence of the AWS IoT resources used (`aws_iot_thing_type`, `aws_iot_thing_group`, `aws_iot_policy`, `aws_iot_provisioning_template`, `aws_iot_certificate`) and the `csr` argument.
- The `setup-terraform` 4.x line.

Items **not** verified in this session; confirm before production use:

- The `template_body` schema and managed policy name for fleet provisioning.
- Exact argument names for `aws_iot_thing_type` and `aws_iot_thing_group` blocks under your pinned AWS provider major version.
- Whether the Terraform 1.15 line changes any behavior shown here.
- Current major versions of the third-party GitHub Actions used in the pipeline.
- The claim that `aws_iot_certificate` private keys are stored in plaintext, which is community-reported rather than confirmed from provider reference text.
- The plan-time scaling model, which is unbenchmarked.

**Conclusion**

Terraform gives a robotics fleet a reproducible, reviewable cloud control plane: identity registry, messaging permissions, artifact storage, and supporting services. Its value depends on disciplined state handling (remote, locked, access-controlled, secret-free), small and well-bounded state files, tested modules, and CI-gated applies. It works best when you keep per-device and rollout-time concerns out of the declarative model and in provisioning and OTA tooling designed for them.

**Next Steps**

- Build the lab configuration in a sandbox account and iterate on the policy design.
- Add policy-as-code checks to the pipeline and a scheduled drift job.
- Evaluate whether a managed platform (HCP Terraform or an alternative) fits your team's approval and audit needs.

**Related Topics**

- OpenTofu migration and state encryption
- Terraform Stacks and multi-deployment orchestration
- Policy as code (OPA/Rego, Sentinel)
- Secrets management (AWS Secrets Manager, Vault, KMS key policy design)
- GitOps for Kubernetes-based fleet backends (Argo CD, Flux)
- OTA update frameworks (IoT Jobs, Greengrass, Mender, balena, SWUpdate)
- Device identity: X.509 lifecycle, HSMs, secure elements, certificate rotation
- Image build pipelines (Yocto, Nix) and signed artifacts
- Observability for fleets (metrics, logs, alarms as code)
- Terraform module design, versioning, and registries