## Infrastructure as Code and Automation


### Overview

**Infrastructure as Code (IaC)** is the practice of defining and managing infrastructure (networks, compute, storage, identity, platform services, and their configuration) through machine-readable definition files that are versioned, reviewed, tested, and applied by tooling, instead of through manual console clicks or ad hoc scripts. **Automation** is the broader discipline of using software to execute repeatable operational work (provisioning, configuration, deployment, patching, scaling, remediation, compliance checks) with minimal human intervention.

In the context of Digital Maturity & Sustainability, IaC and automation matter because they:

- Make infrastructure **reproducible and auditable**, so environments can be rebuilt from source and every change has an author, a reviewer, and a history.
- Reduce **lead time and human error**, which raises delivery speed and reliability.
- Enable **resource efficiency**: environments can be created on demand, right-sized, scheduled, and destroyed, which lowers cost and energy use.
- Provide a control point for **security, compliance, and governance** through policy as code and enforced review.
- Reduce **key-person risk** by capturing operational knowledge in code and documentation instead of in individuals' heads.

### Core Concepts

| Concept | Definition | Why it matters |
| --- | --- | --- |
| Declarative | You describe the **desired end state**, and the tool computes how to reach it | Easier to reason about, supports plan/preview and drift detection |
| Imperative | You specify the **ordered steps** to execute | Flexible for one-off tasks, but harder to make repeatable and safe |
| Idempotency | Applying the same definition repeatedly yields the same result with no extra side effects | Safe re-runs, safe recovery after partial failure |
| Desired state vs. actual state | What the code says should exist vs. what really exists | The gap between them is **drift** |
| Drift | Divergence of real infrastructure from its definition (manual edits, external automation, failed applies) | Causes outages, security gaps, and unreproducible environments |
| Convergence / reconciliation | The process of moving actual state toward desired state | Basis of GitOps controllers and Kubernetes |
| Immutable infrastructure | Replace components with new versions instead of modifying them in place | Reduces configuration drift and snowflake servers |
| Mutable infrastructure | Components are patched or reconfigured in place | Simpler for some legacy systems, but accumulates drift |
| State | The tool's record of which real resources map to which definitions | Needed for planning changes, and a sensitive asset in its own right |
| Module / reusable component | A parameterized, versioned unit of infrastructure definition | Standardization and reuse, reduced duplication |

Idempotency can be written as a property of an apply operation $f$ acting on a system state $S$ for a fixed definition:

$$f(f(S)) = f(S)$$

A reconciliation loop continuously computes the difference between desired state $D$ and observed state $A$ and acts only when they differ:

$$\Delta = \text{diff}(D, A), \qquad \text{act if } \Delta \neq \varnothing$$

The **drift rate** of a managed estate can be tracked as:

$$\text{Drift rate} = \frac{N_{\text{drifted}}}{N_{\text{managed}}} \times 100$$

where $N_{\text{drifted}}$ is the number of managed resources whose actual state differs from the definition and $N_{\text{managed}}$ is the total number of managed resources.

### The IaC and Automation Landscape

IaC tools address different layers. Most real estates combine several.

| Layer | Purpose | Representative tools (non-exhaustive) |
| --- | --- | --- |
| Provisioning | Create cloud and platform resources (networks, VMs, databases, IAM) | Terraform, OpenTofu, Pulumi, AWS CloudFormation, AWS CDK, Azure Bicep / ARM templates |
| Configuration management | Configure operating systems and software on existing hosts | Ansible, Puppet, Chef, Salt |
| Image building | Produce versioned machine or container images | Packer, Docker/OCI builds, cloud image builders |
| Orchestration and packaging | Run and describe workloads on clusters | Kubernetes manifests, Helm, Kustomize |
| GitOps controllers | Continuously reconcile clusters from Git | Argo CD, Flux |
| Control-plane IaC | Manage cloud resources through Kubernetes-style APIs | Crossplane |
| Policy as code | Enforce rules on definitions and plans | Open Policy Agent (OPA/Rego), HashiCorp Sentinel, Checkov, Trivy |
| Secrets management | Store and deliver credentials safely | HashiCorp Vault, cloud secret managers and KMS, SOPS, External Secrets Operator |
| Pipeline automation | Run validation, tests, plan, and apply | GitHub Actions, GitLab CI, Jenkins, Azure DevOps, and similar CI/CD systems |

**Notes on tooling choices**

- Terraform's license changed in 2023 to a source-available model, and the community-governed **OpenTofu** fork emerged under the Linux Foundation. Check current license terms and compatibility when selecting a provisioning tool [license terms and feature parity change over time].
- General-purpose language tools (Pulumi, AWS CDK) allow loops, conditionals, and unit tests in familiar languages, at the cost of more flexibility to write overly clever code. Domain-specific languages (HCL, Bicep, YAML) are more constrained and often easier to review.
- Cloud-native tools (CloudFormation, Bicep) integrate deeply with one provider, while multi-provider tools trade some depth for portability. Portability of **skills and workflow** is easier to achieve than portability of the resources themselves.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" role="img" aria-label="IaC delivery workflow (svg_diagram)">
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">IaC Delivery Workflow (svg_diagram)</text>
<rect x="20" y="80" width="130" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="85" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Git Repository</text>
<text x="85" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">code, modules, review</text>
<rect x="190" y="80" width="130" height="60" rx="6" fill="#e6eefc" stroke="#333333" />
<text x="255" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CI Pipeline</text>
<text x="255" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">lint, test, scan</text>
<rect x="360" y="80" width="130" height="60" rx="6" fill="#fdf3e3" stroke="#333333" />
<text x="425" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Plan + Policy</text>
<text x="425" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">preview, approval gate</text>
<rect x="530" y="80" width="130" height="60" rx="6" fill="#e9f5e9" stroke="#333333" />
<text x="595" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Apply</text>
<text x="595" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">least-privilege identity</text>
<rect x="700" y="80" width="130" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="765" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Environments</text>
<text x="765" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">cloud, cluster, on-prem</text>
<line x1="150" y1="110" x2="188" y2="110" stroke="#333333" marker-end="url(#arw)" />
<line x1="320" y1="110" x2="358" y2="110" stroke="#333333" marker-end="url(#arw)" />
<line x1="490" y1="110" x2="528" y2="110" stroke="#333333" marker-end="url(#arw)" />
<line x1="660" y1="110" x2="698" y2="110" stroke="#333333" marker-end="url(#arw)" />
<rect x="530" y="185" width="130" height="50" rx="6" fill="#fdf3e3" stroke="#333333" />
<text x="595" y="208" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">State Store</text>
<text x="595" y="224" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">remote, locked, encrypted</text>
<line x1="595" y1="140" x2="595" y2="183" stroke="#333333" stroke-dasharray="4 3" marker-end="url(#arw)" />
<path d="M765,140 L765,262 L85,262 L85,142" fill="none" stroke="#333333" stroke-dasharray="6 3" marker-end="url(#arw)" />
<text x="425" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Drift detection and reconciliation feed findings back into Git as changes</text>
</svg>

**Component responsibilities**

- **Git repository:** the single source of truth. Branch protection, mandatory review, and signed commits create the audit trail.
- **CI pipeline:** formatting, static validation, security scanning, unit-style tests, and module version checks run on every change.
- **Plan and policy:** a preview of exactly what will change, evaluated against policy as code, with human approval for sensitive environments.
- **Apply:** executes the change under a dedicated, least-privilege, short-lived identity (never a shared administrator credential).
- **State store:** records resource mappings. It must be remote, access-controlled, encrypted, locked during writes, and versioned.
- **Drift loop:** scheduled or event-driven comparison of actual vs. desired state, with findings resolved either by reverting the manual change or by codifying it.

### Declarative Provisioning Example

The following Terraform/OpenTofu-style configuration defines a hardened, tagged object-storage bucket with lifecycle rules. Resource arguments and provider behavior vary by provider and tool version, so verify against current provider documentation.

**Example**

```hcl
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote state with locking and encryption.
  # Newer releases also support S3-native lockfiles (use_lockfile) [version-dependent].
  backend "s3" {
    bucket         = "example-org-tfstate"
    key            = "envs/dev/storage/terraform.tfstate"
    region         = "ap-southeast-1"
    dynamodb_table = "example-org-tflock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  type        = string
  description = "Target region."
  default     = "ap-southeast-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment."

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "bucket_name" {
  type        = string
  description = "Globally unique bucket name."
}

locals {
  common_tags = {
    environment = var.environment
    owner       = "platform-team"
    managed_by  = "iac"
  }
}

resource "aws_s3_bucket" "data" {
  bucket = var.bucket_name
  tags   = local.common_tags
}

resource "aws_s3_bucket_versioning" "data" {
  bucket = aws_s3_bucket.data.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data" {
  bucket = aws_s3_bucket.data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "data" {
  bucket                  = aws_s3_bucket.data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Storage hygiene: expire old object versions to avoid indefinite growth.
resource "aws_s3_bucket_lifecycle_configuration" "data" {
  bucket     = aws_s3_bucket.data.id
  depends_on = [aws_s3_bucket_versioning.data]

  rule {
    id     = "expire-noncurrent-versions"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}

output "bucket_arn" {
  value = aws_s3_bucket.data.arn
}
```

**Output** (illustrative plan summary; exact text varies by tool version)

```text
Plan: 5 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + bucket_arn = (known after apply)
```

Running the same definition again after a successful apply is expected to report no changes, which demonstrates idempotency:

```text
No changes. Your infrastructure matches the configuration.
```

### Configuration Automation Example

Configuration management tools apply idempotent tasks to existing hosts. The following Ansible playbook installs and configures a web server. Module names and behavior vary by Ansible version and operating system.

**Example**

```yaml
- name: Configure web servers
  hosts: web
  become: true
  vars:
    app_port: 8080

  tasks:
    - name: Ensure nginx is installed
      ansible.builtin.package:
        name: nginx
        state: present

    - name: Render site configuration
      ansible.builtin.template:
        src: site.conf.j2
        dest: /etc/nginx/conf.d/site.conf
        mode: "0644"
      notify: Reload nginx

    - name: Ensure nginx is enabled and running
      ansible.builtin.service:
        name: nginx
        state: started
        enabled: true

  handlers:
    - name: Reload nginx
      ansible.builtin.service:
        name: nginx
        state: reloaded
```

**Output** (illustrative recap of a second run against an already-configured host; first-run counts depend on host state)

```text
PLAY RECAP *********************************************************
web-1   : ok=4    changed=0    unreachable=0    failed=0    skipped=0
```

`changed=0` on a re-run indicates the tasks are idempotent. The handler runs only when the template task reports a change.

### Reconciliation Loop Illustration

The following dependency-free Python script models the core of declarative tooling: compute a plan as the difference between desired and actual state, apply it, and observe that a second plan is empty. It then simulates manual drift and shows that the next plan detects it. It is a teaching model, not a production tool.

**Example**

```python
import copy


def plan(desired, actual):
    """Return an ordered list of (operation, resource_name) actions."""
    actions = []
    actions += [("create", n) for n in sorted(desired.keys() - actual.keys())]
    actions += [("delete", n) for n in sorted(actual.keys() - desired.keys())]
    actions += [
        ("update", n)
        for n in sorted(desired.keys() & actual.keys())
        if desired[n] != actual[n]
    ]
    return actions


def apply(actions, desired, actual):
    for op, name in actions:
        if op == "delete":
            actual.pop(name)
        else:  # create or update
            actual[name] = copy.deepcopy(desired[name])


def show(title, actions):
    print(title)
    if not actions:
        print("  no changes")
    for op, name in actions:
        print(f"  {op} {name}")


desired = {
    "web-1": {"size": "small", "tags": {"env": "dev"}},
    "web-2": {"size": "small", "tags": {"env": "dev"}},
}
actual = {
    "web-1": {"size": "large", "tags": {"env": "dev"}},
    "web-3": {"size": "small", "tags": {"env": "dev"}},
}

first = plan(desired, actual)
show("Plan 1 (initial):", first)

apply(first, desired, actual)
show("Plan 2 (after apply):", plan(desired, actual))

actual["web-2"]["size"] = "large"  # simulated manual change (drift)
show("Plan 3 (after manual change):", plan(desired, actual))
```

**Output**

```text
Plan 1 (initial):
  create web-2
  delete web-3
  update web-1
Plan 2 (after apply):
  no changes
Plan 3 (after manual change):
  update web-2
```

Real tools add dependency graphs (ordering resources by references), parallelism, provider APIs, state files, and partial-failure handling on top of this core idea.

### GitOps and Cluster Reconciliation

**GitOps** applies IaC principles to runtime deployment: the desired state of a cluster or environment lives in Git, and an in-cluster controller continuously pulls and reconciles it. Changes occur by pull request, not by direct cluster access.

**Example**

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: web
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://git.example.org/platform/deployments.git
    targetRevision: main
    path: apps/web/overlays/dev
  destination:
    server: https://kubernetes.default.svc
    namespace: web
  syncPolicy:
    automated:
      prune: true     # remove resources deleted from Git
      selfHeal: true  # revert manual changes to the cluster
```

**Properties of the GitOps model**

- **Auditability:** every change is a commit with an author and review.
- **Self-healing:** manual edits are reverted by the controller when `selfHeal` is enabled.
- **Reduced credential exposure:** the cluster pulls from Git, so CI does not need broad cluster credentials.
- **Rollback:** reverting a commit restores the previous desired state, subject to data and schema compatibility.

### Delivery Pipeline

```mermaid
flowchart TD
    A[Developer opens pull request] --> B[Format and syntax checks]
    B --> C[Static validation and linting]
    C --> D[Security and misconfiguration scan]
    D --> E[Unit-style and module tests]
    E --> F[Generate plan against target environment]
    F --> G{Policy as code passes?}
    G -- No --> X[Block merge and report violations]
    G -- Yes --> H{Environment requires approval?}
    H -- Yes --> I[Human review of plan]
    H -- No --> J[Merge to main]
    I --> J
    J --> K[Apply using least-privilege identity]
    K --> L[Post-apply verification and smoke tests]
    L --> M{Healthy?}
    M -- No --> N[Roll back by reverting commit and re-applying]
    M -- Yes --> O[Record change and update state]
    N --> O
    O --> P[Scheduled drift detection]
    P --> A
```

A typical command sequence for a Terraform/OpenTofu-style workflow (command names and flags vary by tool and version):

```bash
terraform fmt -check -recursive
terraform init -input=false
terraform validate
tflint
terraform plan -input=false -out=tfplan
terraform show -json tfplan > plan.json
opa eval --fail-defined -i plan.json -d policy/ "data.terraform.tags.deny[_]"
terraform apply -input=false tfplan
```

Applying the **saved plan file** that was reviewed (instead of re-planning at apply time) ensures that what was approved is what is executed, provided the plan has not become stale.

### Policy as Code

**Policy as code** expresses organizational rules (required tags, encryption, allowed regions, forbidden public exposure, instance size caps) in executable form so they run automatically on plans and live configuration.

**Example** (OPA/Rego, illustrative; syntax varies by OPA version)

```rego
package terraform.tags

import rego.v1

required := {"environment", "owner"}

tags_of(rc) := t if {
    t := rc.change.after.tags
    is_object(t)
} else := {}

deny contains msg if {
    some rc in input.resource_changes
    rc.type == "aws_s3_bucket"
    "create" in rc.change.actions
    missing := required - object.keys(tags_of(rc))
    count(missing) > 0
    msg := sprintf("%s is missing required tags: %v", [rc.address, missing])
}
```

**Policy enforcement levels**

| Level | Behavior | Use |
| --- | --- | --- |
| Advisory | Warn but allow | Introducing a new rule, collecting data on impact |
| Soft mandatory | Block unless an authorized override is recorded | Rules with legitimate exceptions |
| Hard mandatory | Always block | Non-negotiable controls (public data exposure, forbidden regions) |

Introduce rules at the advisory level first, measure violations, fix the backlog, then escalate enforcement, so that policy adoption does not stall delivery.

### State, Environments, and Module Design

#### State Management

- Store state **remotely** with **locking** to prevent concurrent writes, **encryption at rest**, and **versioning** for recovery.
- Treat state as **sensitive**: it can contain resource attributes including secrets in plaintext, depending on the resources used.
- **Split state** by environment and by component (network, data, application) to limit blast radius and speed up plans. A single monolithic state file turns every change into a high-risk event.
- Never edit state by hand except through the tool's supported state commands, and only with a backup.

#### Environment Strategy

| Approach | Description | Trade-offs |
| --- | --- | --- |
| Directory or repository per environment | Separate roots with separate state, shared modules | Explicit and safe, some duplication |
| Workspaces / stacks | One definition with multiple state instances | Less duplication, easier to apply to the wrong target without guardrails |
| Account/subscription per environment | Cloud-level isolation of dev, staging, prod | Strong blast-radius and billing isolation, more setup overhead |

Promote changes through environments using the **same code** and **different variable values**, so that what was tested is what reaches production.

#### Module Design

- Keep modules **small, single-purpose, and parameterized** with validated inputs and documented outputs.
- **Version and pin** modules and providers (use lock files) so that upgrades are deliberate.
- Avoid deeply nested module hierarchies and avoid abstracting so heavily that engineers cannot tell what will be created.
- Publish approved modules in an internal registry as the "paved road", with secure and compliant defaults.

**Example** (consuming a versioned internal module)

```hcl
module "app_network" {
  source  = "git::https://git.example.org/platform/modules.git//network?ref=v2.3.1"

  environment = var.environment
  cidr_block  = "10.20.0.0/16"
  az_count    = 2
}
```

### Testing Infrastructure Code

| Layer | What it checks | Typical tools | Speed |
| --- | --- | --- | --- |
| Format and syntax | Style, parseability | `fmt` commands, `validate` | Seconds |
| Static analysis / lint | Provider-specific mistakes, deprecated arguments | TFLint, ansible-lint, kube-linters | Seconds |
| Security and misconfiguration scan | Insecure defaults, exposure, missing encryption | Checkov, Trivy, cloud-specific scanners | Seconds to minutes |
| Policy evaluation | Organizational rules against the plan | OPA, Sentinel | Seconds |
| Unit-style tests | Module logic with mocked or plan-only providers | Native test frameworks (for example `terraform test`), CDK assertions | Seconds to minutes |
| Integration tests | Real resources in a sandbox, then assertions, then teardown | Terratest, Molecule (Ansible), Kitchen-style tools | Minutes |
| Post-deploy verification | Smoke tests, health checks, compliance scans on live infrastructure | Scripts, synthetic checks, cloud config rules | Minutes |

**Guidance**

- Run the fast layers on every pull request. Run costly integration tests on a schedule or on module changes.
- Integration tests create real, billable, energy-consuming resources, so enforce **automatic teardown** and a **time-to-live tag**, and run them in an isolated sandbox account.
- Test **failure paths** (invalid inputs, quota errors, partial applies), not only the happy path.

### Secrets, Identity, and Supply-Chain Security

| Risk | Description | Mitigation |
| --- | --- | --- |
| Hardcoded secrets | Credentials committed to repositories or embedded in state | Secret scanning in CI, secret managers, short-lived credentials, SOPS or equivalent for encrypted values |
| Over-privileged pipeline | CI uses an administrator role | Separate roles per environment and component, least privilege, scoped permissions boundaries |
| Long-lived keys | Static access keys stored as CI variables | Workload identity / OIDC federation for short-lived tokens |
| State exposure | State readable by too many identities | Restrict access, encrypt, audit reads |
| Unreviewed changes | Direct pushes or console edits bypass control | Branch protection, required reviews, restricted console write access, break-glass procedure with logging |
| Provider and module supply chain | Compromised or unexpectedly changed dependencies | Pin versions, use dependency lock files, verify signatures and checksums where supported, use private registries or mirrors |
| Image tampering | Untrusted base images or artifacts | Signed images, SBOM generation, vulnerability scanning, trusted registries |
| Plan/apply mismatch | Infrastructure changes between review and apply | Apply saved plan, short plan validity, re-plan on staleness |

A **break-glass** procedure (a logged, time-limited emergency path to make console changes) is a realistic necessity. Pair it with a rule that every break-glass change is back-ported into code afterward.

### Drift Detection and Remediation

**Causes of drift:** manual console changes during incidents, other automation modifying the same resources, provider-side changes, failed or partially applied runs, and expired or rotated external dependencies.

**Detection methods**

- Scheduled refresh-only or read-only plans (for example `terraform plan -refresh-only`, behavior depends on tool version).
- GitOps controllers reporting out-of-sync status.
- Cloud-native configuration and compliance rules.
- Audit-log monitoring for console or API writes made outside the pipeline identity.

**Remediation choices**

| Choice | When appropriate |
| --- | --- |
| Revert to code (re-apply) | The manual change was unauthorized or accidental |
| Codify the change (update the definition) | The manual change was a legitimate emergency fix |
| Import then manage | A resource was created outside IaC and should now be governed |
| Accept and exclude (with documented justification) | Attribute managed by another system, such as autoscaler-controlled counts |

For brownfield estates, adopt IaC **incrementally**: inventory resources, import them into state (import commands or import blocks, depending on the tool and version), write definitions that produce an **empty plan**, and only then begin making changes through code.

### Automation Beyond Provisioning

| Category | Examples |
| --- | --- |
| Lifecycle automation | Patching windows, certificate renewal, key rotation, OS and runtime upgrades, image refresh |
| Operations automation | Auto-scaling, self-healing restarts, runbook execution, backup and restore verification |
| Event-driven automation | Respond to alerts or cloud events with functions or workflows (for example quarantine a public bucket, restart an unhealthy service) |
| Cost and resource governance | Scheduled shutdown of non-production, orphaned-resource cleanup, TTL-based environment expiry, budget alerts |
| Access automation | Joiner/mover/leaver account provisioning, time-bound privileged access |
| Compliance automation | Continuous control checks, evidence collection for audits, configuration baselines |
| Developer self-service | Templates and portals that provision approved stacks on demand within guardrails |

**Decide what to automate** by frequency, risk, and effort. Break-even for building an automation can be estimated as:

$$n^{*} = \frac{C_{\text{build}}}{C_{\text{manual}} - C_{\text{auto}}}$$

where $n^{*}$ is the number of executions needed to recover the build effort, $C_{\text{build}}$ is the one-time effort to create and test the automation, $C_{\text{manual}}$ is the effort per manual execution, and $C_{\text{auto}}$ is the per-execution cost of the automated run, including its share of maintenance.

**Example:** building takes 40 hours, a manual run takes 2 hours, and an automated run costs 0.1 hours (monitoring and upkeep).

$$n^{*} = \frac{40}{2 - 0.1} = \frac{40}{1.9} \approx 21.05$$

The automation pays back after about 22 executions on effort alone. This ignores reduced error rates, faster recovery, and audit value, which often justify automation sooner.

### Measurement

**Delivery and reliability metrics** (commonly grouped under the DORA research program; naming has evolved between reports):

| Metric | Definition |
| --- | --- |
| Deployment frequency | How often changes reach production |
| Lead time for changes | Time from commit to running in production |
| Change failure rate | Share of changes that cause degraded service or require remediation |
| Time to restore | Time to recover from a failed change or incident |

$$\text{Change failure rate} = \frac{N_{\text{failed changes}}}{N_{\text{deployments}}} \times 100$$



$$\text{Availability} = \frac{MTBF}{MTBF + MTTR}$$

where $MTBF$ is the mean time between failures and $MTTR$ is the mean time to recovery.

**IaC-specific indicators**

- **Coverage:** share of resources under IaC management vs. total discovered resources.
- **Drift rate** (defined above) and mean time to resolve drift.
- **Plan success rate** and **apply failure rate**.
- **Policy violation rate** by rule and trend over time.
- **Environment provisioning time** and **rebuild time** (a recovery drill measure).
- **Idle and orphaned resource count**.
- **Manual change rate:** console or API writes outside the pipeline identity.

Interpret metrics as signals for improvement, avoid using them to rank individuals, and be cautious about gaming (for example inflating deployment frequency with trivial changes).

### Digital Maturity Perspective

| Level | Stage | IaC and automation capability |
| --- | --- | --- |
| 1 | Initial / ad hoc | Manual console changes, undocumented environments, scripts on individual machines |
| 2 | Developing | Some scripts and templates in version control, inconsistent use, manual apply, snowflake servers |
| 3 | Defined | Standard IaC tooling, remote state, CI validation, reusable modules, defined environments and review process |
| 4 | Managed | Policy as code, automated testing, GitOps or pipeline-only changes, drift detection, measured delivery and reliability metrics, secrets and identity controls |
| 5 | Optimizing | Self-service platform with paved roads, continuous compliance, automated remediation, ephemeral environments by default, cost and carbon tracked per change, regular rebuild and disaster-recovery drills |

Maturity depends on **process discipline, access control, and feedback loops** more than on tool choice. A team using a modest tool with enforced review, tested modules, and no manual console writes is generally more mature than a team with an advanced tool and widespread bypass.

### Sustainability Considerations

#### Environmental

IaC and automation make resource use **visible, controllable, and reversible**, which is a precondition for reducing waste.

- **Scheduled non-production environments:** shut down development and test systems outside working hours. The fraction of runtime avoided is:

$$\text{Reduction} = \frac{H_{\text{always-on}} - H_{\text{scheduled}}}{H_{\text{always-on}}}$$

**Example:** always-on is 168 hours per week. A schedule of 10 hours per day, 5 days per week gives 50 hours.

$$\text{Reduction} = \frac{168 - 50}{168} = \frac{118}{168} \approx 0.702$$

That is about a 70% reduction in compute runtime hours for those environments, with proportional reductions in cost and (approximately) operational energy use. Actual energy savings depend on hardware, idle power draw, and whether the provider reallocates the freed capacity [Inference].

- **Ephemeral environments with TTL tags:** create per-branch or per-test environments on demand and destroy them automatically on merge or expiry.
- **Right-sizing and autoscaling:** codify instance sizes and scaling bounds, and review utilization data on a schedule.
- **Orphan cleanup:** automated detection and removal of unattached volumes, idle load balancers, stale snapshots, and unused IP addresses.
- **Storage lifecycle policies:** tiering and expiry rules (as in the bucket example) prevent unbounded data growth.
- **Efficient pipelines:** cache dependencies, run expensive tests only when relevant files change, and avoid redundant full-estate plans.
- **Tagging for attribution:** enforce cost-center, owner, and environment tags through policy so that resource consumption and emissions can be attributed to teams.
- **Region and placement choices:** where latency and data-residency rules allow, prefer regions or providers with lower grid carbon intensity and published efficiency data. Emissions for a workload can be approximated as:

$$CO_2e = E \times PUE \times CI$$

where $E$ is IT equipment energy, $PUE$ is the facility's Power Usage Effectiveness (total facility energy divided by IT equipment energy), and $CI$ is grid carbon intensity. Obtain actual values from your provider's reporting rather than generic estimates [Unverified for any specific vendor].

- **Hardware choices:** processor architecture and instance family can change energy per unit of work. Benchmark your own workload before assuming a benefit [Inference].
- **Lifecycle for owned hardware:** reproducible configuration makes it practical to extend hardware life and redeploy equipment, because rebuilding a machine becomes cheap and reliable.
- **Tool footprint:** IaC pipelines themselves consume CI runner time. Right-size runners and cancel superseded runs.

#### Social and Economic

- **Resilience of services:** reproducible infrastructure shortens recovery time, which matters for public-facing and public-sector services that communities depend on.
- **Knowledge continuity:** code and documentation reduce key-person dependency and speed onboarding.
- **Workforce wellbeing:** automation of repetitive, error-prone, after-hours tasks reduces on-call burden and burnout risk. Pair automation with reskilling so that staff move toward platform, reliability, and security roles instead of being displaced without support.
- **Cost predictability:** codified sizing, budgets, and guardrails reduce surprise spend, which supports sustainable financing for smaller organizations and local governments.
- **Vendor and skill portability:** prefer open formats, avoid unnecessary proprietary coupling, and document exit paths, to protect long-term economic flexibility.
- **Data protection and residency:** codified region, encryption, and logging settings help demonstrate compliance with data protection laws (for example the Philippines Data Privacy Act of 2012, GDPR). Requirements vary by jurisdiction and change over time, and this is not legal advice.
- **Accessibility of tooling:** keep documentation, runbooks, and dashboards readable and accessible, and avoid concentrating operational knowledge in one language, timezone, or small team.

### Adoption Roadmap

1. **Establish scope and goals:** pick a high-value, low-risk starting domain (for example a development network or a storage layer) and define success metrics.
2. **Inventory and baseline:** discover existing resources and owners, measure current provisioning time, drift, manual change rate, and idle resources.
3. **Choose tooling and conventions:** select provisioning, configuration, and pipeline tools, and agree on naming, tagging, repository layout, and module standards.
4. **Set up foundations:** remote encrypted state with locking, separate accounts or subscriptions per environment, identity federation, and secret management.
5. **Build the pipeline:** formatting, validation, linting, security scan, plan, review, and apply. Block direct console writes for managed resources.
6. **Create the paved road:** a small set of secure, versioned, documented modules and templates that teams are encouraged to adopt.
7. **Add policy as code:** begin in advisory mode, then escalate enforcement.
8. **Import brownfield resources gradually:** aim for an empty plan before making changes through code.
9. **Introduce testing and drift detection:** add scheduled drift runs and sandbox integration tests with automatic teardown.
10. **Automate operations and efficiency:** scheduled shutdowns, orphan cleanup, patching, certificate rotation, and cost and carbon reporting.
11. **Practice recovery:** regularly rebuild a non-production environment from scratch, and run disaster-recovery drills from code.
12. **Review and evolve:** audit access, retire stale modules, upgrade providers deliberately, and measure outcomes against the baseline.

### Common Pitfalls

- Keeping the console as a parallel "quick fix" path and never reconciling the resulting drift.
- Using one giant state file or one shared pipeline role for every environment.
- Committing secrets, or leaving state readable by wide audiences.
- Applying without reviewing the plan, or re-planning at apply time so that the reviewed plan is not what runs.
- Using unpinned provider or module versions, so a routine run changes behavior unexpectedly.
- Over-abstracting modules until nobody can predict what will be created.
- Writing cleverness-heavy code in general-purpose languages that reviewers cannot follow.
- Skipping testing because "infrastructure is just config", then discovering failures only in production.
- Running costly integration tests without teardown and TTL tags.
- Enforcing strict policies on day one without a remediation path, which drives teams to bypass the pipeline.
- Automating a broken process instead of simplifying it first.
- Leaving non-production environments running continuously.
- Neglecting documentation and ownership, so modules rot with no maintainer.
- Treating IaC as a one-time project instead of a product with a backlog, owner, and lifecycle.

**Key Points**

- IaC defines infrastructure as versioned, reviewable, testable code. Automation executes operational work repeatably.
- Declarative definitions with idempotent application make runs safe to repeat and enable previews and drift detection.
- Provisioning, configuration management, image building, GitOps, policy, and secrets tools solve different layers and are usually combined.
- Remote, locked, encrypted, and split state limits risk and blast radius.
- The pipeline (validate, scan, test, plan, policy, approve, apply, verify) is the control point for quality, security, and compliance.
- Least-privilege, short-lived identities and pinned dependencies protect against credential and supply-chain risk.
- Drift is inevitable without enforcement, so detect it continuously and resolve it by reverting or codifying.
- Maturity is measured by discipline, coverage, and feedback loops, not by tool sophistication.
- Sustainability gains come from scheduling, right-sizing, ephemeral environments, orphan cleanup, storage lifecycle rules, efficient pipelines, and attributable tagging, while also supporting workforce wellbeing and resilient public services.

**Conclusion**

Infrastructure as Code and automation turn infrastructure from a hand-maintained asset into a governed, reproducible product: every change is proposed, reviewed, tested, applied under a controlled identity, and monitored for drift. Organizations at higher digital maturity combine declarative definitions, policy as code, GitOps-style reconciliation, and measured delivery and reliability metrics, while using the same machinery to reduce waste through scheduling, right-sizing, and automatic cleanup. Done well, it improves speed, security, resilience, and resource efficiency together, provided that people, ownership, and process receive as much attention as the tools.

**Related Topics**

- Terraform and OpenTofu workflows, state backends, and module registries
- Configuration management with Ansible, Puppet, and Chef
- Immutable infrastructure and image pipelines with Packer
- GitOps with Argo CD and Flux
- Kubernetes manifests, Helm, and Kustomize
- Policy as Code with OPA/Rego and Sentinel
- Secrets management and workload identity federation
- CI/CD pipeline design and release strategies
- Platform engineering and internal developer platforms
- Observability, SRE practices, and disaster recovery testing
- FinOps and cloud cost governance
- Carbon-aware computing and Green Software practices