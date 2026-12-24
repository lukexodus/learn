## DevOps, CI/CD and Platform Engineering


### Definition and Purpose

**DevOps** is a set of cultural values, practices, and tooling that unify software development and IT operations so that teams can deliver changes to production quickly, safely, and repeatably. **Continuous Integration (CI)** is the practice of merging small code changes into a shared mainline frequently, with each change automatically built and tested. **Continuous Delivery (CD)** keeps software in an always-releasable state so that any change can be deployed to production through an automated pipeline, with a human approval step if desired. **Continuous Deployment** goes one step further: every change that passes the pipeline is deployed to production automatically. **Platform engineering** is the discipline of designing and operating an **internal developer platform (IDP)**, a curated, self-service layer of tools, workflows, and infrastructure that reduces the cognitive load on product teams and provides consistent, secure paths to production.

The acronym "CD" is used for both Continuous Delivery and Continuous Deployment, so confirm which meaning a given team or tool intends.

| Term | Core idea | Example |
| --- | --- | --- |
| DevOps | Shared ownership of building and running software | A team that writes, deploys, and monitors its own service |
| CI | Frequent integration with automated build and test | Every pull request triggers compile, unit tests, and static analysis |
| Continuous Delivery | Always-releasable artifacts, release by decision | A tested artifact waits for a manual approval to promote |
| Continuous Deployment | Automatic release of every passing change | Merge to main goes to production with no manual gate |
| Infrastructure as Code (IaC) | Infrastructure defined in version-controlled files | A declarative template that creates a network and database |
| GitOps | Git as the source of truth for desired system state, reconciled automatically | A controller applies manifests from a repository to a cluster |
| Site Reliability Engineering (SRE) | Applying software engineering to operations, with explicit reliability targets | Service level objectives and error budgets |
| Platform engineering | Building an internal product that enables developer self-service | A portal where a team provisions a new service from a template |
| Golden path | A supported, opinionated route that makes the right way the easy way | A template that includes a pipeline, monitoring, and security scanning |
| DevSecOps | Security integrated across the delivery lifecycle | Dependency scanning and secret detection in every pipeline |

**Key Points**

- DevOps is primarily a **cultural and organizational** change. Buying tools without changing ownership, feedback loops, and collaboration rarely produces the intended results.
- CI/CD is the **technical backbone** that makes small, frequent, low-risk releases possible.
- Platform engineering treats the internal platform as a **product** whose customers are developers. Adoption is earned through usefulness, not mandated.
- Speed and stability are not opposing goals. Research programs such as DORA report that high-performing teams tend to achieve both. [Inference] Correlation does not guarantee that adopting a single practice will reproduce the result in every organization.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How DevOps, CI/CD, and platform engineering affect it |
| --- | --- |
| Digital maturity | Automated, repeatable delivery is a defining capability of mature digital organizations, because it determines how quickly the organization can respond to change. |
| Modernization sequencing | Delivery automation, test automation, and observability are foundations that should be in place before large migrations or re-architecture. |
| Risk reduction | Small, frequent changes are easier to test, review, and roll back than large infrequent releases. |
| Security and compliance | Policy checks, scanning, and audit trails embedded in pipelines produce consistent, evidenced controls. |
| Cost and efficiency | Automation reduces manual toil, but pipelines, environments, and tooling have their own run costs that need governance. |
| Developer experience and retention | Reducing friction and cognitive load improves productivity. [Inference] The size of the effect varies by organization and is hard to measure precisely. |
| Sustainability | Pipelines and environments consume compute and energy. Efficient pipelines, ephemeral environments, and right-sized infrastructure reduce waste. [Inference] Net effect depends on build volume, caching, hardware efficiency, and energy source. |
| Standardization | A platform with golden paths reduces tool sprawl and duplicated effort across teams. |

### Core Principles of DevOps

The **CALMS** framework summarizes the DevOps mindset.

| Letter | Principle | Meaning |
| --- | --- | --- |
| C | Culture | Shared responsibility, blameless learning, collaboration across roles |
| A | Automation | Automate build, test, deployment, provisioning, and compliance checks |
| L | Lean | Limit work in progress, reduce batch size, eliminate waste |
| M | Measurement | Use data (delivery metrics, service metrics) to guide decisions |
| S | Sharing | Share knowledge, tools, and responsibility across teams |

The **Three Ways** (from the DevOps literature) describe the flow of work:

1. **Flow**: accelerate work from development to operations to the customer, using small batches and automation.
2. **Feedback**: create fast, amplified feedback loops from production back to development.
3. **Continual learning**: foster experimentation, learn from failure, and make improvement part of daily work.

### The Delivery Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">CI/CD Delivery Pipeline (svg_diagram)</text>
<rect x="15" y="80" width="105" height="70" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="67" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Commit</text>
<text x="67" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Pull request</text>
<rect x="140" y="80" width="105" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="192" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Build</text>
<text x="192" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Compile, package</text>
<rect x="265" y="80" width="105" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="317" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Test</text>
<text x="317" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Unit, scan, lint</text>
<rect x="390" y="80" width="105" height="70" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="442" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Artifact</text>
<text x="442" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Versioned, signed</text>
<rect x="515" y="80" width="105" height="70" rx="8" fill="#e1bee7" stroke="#6a1b9a" stroke-width="2" />
<text x="567" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Deploy</text>
<text x="567" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Staging, canary</text>
<rect x="640" y="80" width="145" height="70" rx="8" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="712" y="110" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Operate</text>
<text x="712" y="128" font-size="10" text-anchor="middle" fill="#1a1a1a">Monitor, respond</text>
<line x1="120" y1="115" x2="138" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#pl)" />
<line x1="245" y1="115" x2="263" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#pl)" />
<line x1="370" y1="115" x2="388" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#pl)" />
<line x1="495" y1="115" x2="513" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#pl)" />
<line x1="620" y1="115" x2="638" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#pl)" />
<path d="M712,150 L712,230 L67,230 L67,152" fill="none" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#pl)" />
<text x="390" y="222" font-size="11" text-anchor="middle" fill="#1a1a1a">Feedback from production informs the next change</text>
<text x="390" y="270" font-size="11" text-anchor="middle" fill="#1a1a1a">Security checks, policy gates, and observability apply across every stage</text>
</svg>

### Source Control and Branching Strategies

Source control is the foundation of CI/CD. All code, configuration, pipeline definitions, and infrastructure definitions belong under version control.

| Strategy | Description | Strengths | Risks |
| --- | --- | --- | --- |
| **Trunk-based development** | Developers integrate to a single main branch at least daily, using short-lived branches and feature flags | Minimal merge pain, supports continuous integration in the true sense | Requires strong automated tests and feature flag discipline |
| **GitHub Flow** | Short-lived feature branches merged via pull request into main, which is always deployable | Simple, fits continuous delivery | Long-lived branches erode benefits |
| **Gitflow** | Long-lived develop and release branches plus feature and hotfix branches | Structured, suits scheduled releases | Heavy merge overhead, slower feedback |
| **Release branching** | Branches cut per supported release for maintenance | Needed when multiple versions are supported | Backporting effort |

**Key Points**

- Continuous integration is defined by **frequency of integration**, not by the presence of a CI server. Long-lived branches that are only merged weekly are not continuous integration, even if a server builds them.
- **Feature flags** decouple deployment from release, letting incomplete work reach production safely while hidden from users.
- **Protected main branches**, required reviews, and required status checks keep the mainline healthy.

### Continuous Integration in Depth

| Practice | Purpose |
| --- | --- |
| Commit small and often | Reduce merge conflicts and isolate failures |
| Build on every change | Detect breakage immediately |
| Keep the build fast | Preserve fast feedback, since slow pipelines are bypassed |
| Fix broken builds immediately | Maintain a trustworthy mainline |
| Build once, promote the same artifact | Avoid differences between tested and deployed output |
| Use reproducible builds | Same inputs give the same outputs, aiding audit and debugging |
| Cache dependencies and layers | Reduce build time and energy consumption |
| Run tests in parallel | Shorten the feedback loop |
| Quarantine flaky tests | Prevent erosion of trust in the suite |

#### Test Automation Pyramid

| Layer | Scope | Speed | Quantity |
| --- | --- | --- | --- |
| Unit tests | A function or class in isolation | Very fast | Many |
| Integration and component tests | A service with real or faked dependencies | Moderate | Fewer |
| Contract tests | Agreement between a provider and its consumers | Fast | Targeted |
| End-to-end tests | Full user journeys | Slow | Few, critical paths only |
| Non-functional tests | Performance, security, accessibility, resilience | Varies | Scheduled or gated |

A healthy suite has many fast tests and few slow ones. An inverted pyramid (mostly end-to-end tests) produces slow, brittle pipelines.

### Continuous Delivery and Deployment

#### Deployment Strategies

| Strategy | Description | Benefit | Trade-off |
| --- | --- | --- | --- |
| **Recreate** | Stop old version, start new | Simple | Downtime |
| **Rolling update** | Replace instances gradually | No downtime, low extra capacity | Mixed versions run together; slower rollback |
| **Blue/green** | Two full environments, switch traffic between them | Fast rollback | Temporary duplicate capacity |
| **Canary** | Route a small share of traffic to the new version, then expand | Limits blast radius, real traffic validation | Needs routing and metrics automation |
| **Feature flags / dark launch** | Deploy code disabled, enable for selected users | Separates deploy from release | Flag debt, testing combinations |
| **Shadow / mirror traffic** | Send copies of live traffic to the new version without returning its responses | Safe validation | Cost and side-effect handling |

```mermaid
flowchart TD
    A[Merge to main] --> B[Build and unit test]
    B --> C{Tests and scans pass?}
    C -- No --> D[Fail pipeline and notify author]
    C -- Yes --> E[Publish versioned artifact]
    E --> F[Deploy to staging]
    F --> G[Automated integration and smoke tests]
    G --> H{Approval required?}
    H -- Yes --> I[Manual approval]
    H -- No --> J[Canary release to production]
    I --> J
    J --> K{Canary metrics healthy?}
    K -- Yes --> L[Roll out to all traffic]
    K -- No --> M[Automatic rollback]
```

#### Rollback and Roll-Forward

- **Rollback**: redeploy the previous known-good version. It is fast when changes are backward compatible.
- **Roll-forward**: ship a fix quickly instead of reverting. It suits situations where rollback is unsafe, such as irreversible data changes.
- **Database changes** are the hard part. Use the **expand and contract** approach: add new structures in a backward-compatible way, migrate consumers, then remove the old structures in a later release.

### Example: A CI/CD Pipeline Definition

A provider-neutral pipeline sketch in YAML. Syntax differs between CI systems, so the structure is illustrative and not a specific tool's schema.

`pipeline.yaml`:

```yaml
pipeline:
  name: document-service
  trigger:
    branches: [main]
    pull_requests: true
  stages:
    - name: build
      steps:
        - run: make build
        - cache: [dependencies]
    - name: test
      parallel:
        - run: make unit-test
        - run: make lint
        - run: make dependency-scan
        - run: make secret-scan
    - name: package
      when: branch == main
      steps:
        - run: make container-image
        - run: make sign-artifact
        - publish: registry
    - name: deploy-staging
      when: branch == main
      steps:
        - deploy: staging
        - run: make smoke-test
    - name: deploy-production
      when: branch == main
      approval: required
      strategy: canary
      steps:
        - deploy: production
        - verify: slo-health-check
      on_failure: rollback
```

**Output**

For a merge to `main` where all checks succeed, the run proceeds through build, parallel test jobs, packaging, staging deployment, an approval pause, and a canary production release. A failing dependency scan stops the pipeline at the test stage and the later stages do not run. The `approval: required` line makes this a continuous delivery pipeline. Removing it would make it continuous deployment.

### Infrastructure as Code and Environment Management

| Practice | Description |
| --- | --- |
| **Declarative definitions** | Describe desired state, and let the tool reconcile it |
| **Version control and review** | Infrastructure changes go through pull requests |
| **Immutable infrastructure** | Replace components instead of modifying them in place |
| **Environment parity** | Keep development, staging, and production as similar as practical |
| **Ephemeral environments** | Create short-lived environments per branch or pull request and destroy them afterward |
| **Drift detection** | Detect and correct manual changes that diverge from the code |
| **Modules and reuse** | Package common patterns for consistent reuse |
| **State management** | Store tool state securely with locking and backup |
| **Secrets handling** | Never store secrets in code. Use a secrets manager and short-lived credentials |

#### GitOps

GitOps applies the same version-control workflow to runtime state. Desired state lives in a repository, and an automated agent continuously reconciles the running system to match it.

| Principle | Meaning |
| --- | --- |
| Declarative | The system's desired state is expressed declaratively |
| Versioned and immutable | The desired state is stored in a system that keeps history |
| Pulled automatically | An agent pulls the desired state instead of external systems pushing changes in |
| Continuously reconciled | The agent detects and corrects drift |

Benefits include an audit trail through commit history, simple rollback by reverting a commit, and reduced need to give pipelines direct production credentials. [Inference] The pull model can improve security posture, although actual benefit depends on how access to the repository and agent is controlled.

### Example: Policy as Code Gate

A pipeline can enforce rules before deployment. The Python sketch below checks a simplified deployment manifest against organizational policy. It is a conceptual illustration, and production teams typically use a dedicated policy engine.

`policy_gate.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys

import yaml

REQUIRED_LABELS = {"owner", "cost_center", "environment"}


def check(manifest: dict) -> list[str]:
    errors: list[str] = []
    name = manifest.get("name", "<unnamed>")
    labels = set(manifest.get("labels", {}))
    missing = REQUIRED_LABELS - labels
    if missing:
        errors.append(f"{name}: missing labels {sorted(missing)}")
    image = manifest.get("image", "")
    if image.endswith(":latest") or ":" not in image:
        errors.append(f"{name}: image must use a pinned version tag")
    if manifest.get("run_as_root", False):
        errors.append(f"{name}: must not run as root")
    resources = manifest.get("resources", {})
    if "cpu_limit" not in resources or "memory_limit" not in resources:
        errors.append(f"{name}: cpu_limit and memory_limit are required")
    return errors


def main(path: str) -> int:
    with open(path, encoding="utf-8") as f:
        manifests = yaml.safe_load(f)["deployments"]
    all_errors: list[str] = []
    for m in manifests:
        all_errors.extend(check(m))
    if all_errors:
        print("\n".join(all_errors))
        return 1
    print("All deployments comply with policy.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

`deployments.yaml`:

```yaml
deployments:
  - name: records-api
    image: registry.example.org/records-api:1.4.2
    labels: {owner: records-team, cost_center: "4410", environment: prod}
    run_as_root: false
    resources: {cpu_limit: "500m", memory_limit: "512Mi"}
  - name: legacy-batch
    image: registry.example.org/legacy-batch:latest
    labels: {owner: finance-systems}
    run_as_root: true
    resources: {cpu_limit: "1000m"}
```

**Output**

```text
legacy-batch: missing labels ['cost_center', 'environment']
legacy-batch: image must use a pinned version tag
legacy-batch: must not run as root
legacy-batch: cpu_limit and memory_limit are required
```

`records-api` complies and produces no messages. The script exits with status 1, so the pipeline blocks the deployment. Order of the sorted labels follows alphabetical order.

### DevSecOps: Security in the Pipeline

| Stage | Control | Purpose |
| --- | --- | --- |
| Plan and design | Threat modeling, security requirements | Find design-level risks early |
| Commit | Secret scanning, pre-commit hooks | Prevent credentials entering the repository |
| Build | Static application security testing (SAST), dependency scanning (software composition analysis) | Find code and dependency weaknesses |
| Package | Container image scanning, artifact signing, software bill of materials (SBOM) | Provenance and vulnerability visibility |
| Test | Dynamic testing (DAST), fuzzing, infrastructure scanning | Find runtime and configuration weaknesses |
| Deploy | Policy as code, admission control, least-privilege deploy credentials | Prevent non-compliant releases |
| Operate | Runtime detection, patching, audit logging, vulnerability management | Detect and respond to threats |

**Key Points**

- **Shift left** means finding issues earlier, when they are cheaper to fix. It does not mean the security team disappears. Security enables teams with guardrails and shared tooling.
- **Software supply chain security** is a growing focus. Practices such as signed artifacts, provenance attestations, pinned dependencies, and SBOMs help establish what is running and where it came from. Frameworks such as SLSA (Supply-chain Levels for Software Artifacts) describe maturity levels for build integrity.
- Scanner output needs triage. [Inference] Teams that block on every low-severity finding often end up bypassing the gate, so thresholds should reflect risk.
- Pipelines are high-value targets because they hold credentials and deploy rights. Use short-lived credentials, least privilege, isolated runners, and protected pipeline definitions.

### Observability and Operations

| Pillar | Practice |
| --- | --- |
| **Metrics** | Request rate, error rate, latency percentiles, and saturation per service |
| **Logs** | Structured, correlated by request ID, free of unnecessary sensitive data |
| **Traces** | Distributed tracing with propagated context across services |
| **Events and change markers** | Record deployments on dashboards to correlate changes with incidents |
| **Alerting** | Alert on user-impacting symptoms, route to an owner with a runbook |
| **Incident management** | Defined roles, communication, and blameless post-incident reviews |

#### SLOs and Error Budgets

Site Reliability Engineering uses **service level indicators (SLIs)**, **service level objectives (SLOs)**, and **error budgets** to balance reliability against delivery speed.

For an availability SLO of $S$ over a window of $T$ minutes, the error budget in minutes is:

$$B = (1 - S) \times T$$

**Example**

For a 99.9% availability SLO over a 30-day window, $T = 30 \times 24 \times 60 = 43{,}200$ minutes, so:

$$B = (1 - 0.999) \times 43{,}200 = 43.2 \text{ minutes}$$

If incidents and failed releases have consumed most of the 43.2 minutes, the team slows feature releases and invests in reliability. If plenty of budget remains, the team can release more aggressively. SLO targets should reflect real user needs, since higher targets cost disproportionately more.

### Measuring Delivery Performance

The **DORA metrics** are widely used indicators of software delivery performance.

| Metric | Definition | Direction |
| --- | --- | --- |
| **Deployment frequency** | How often changes are deployed to production | Higher is better |
| **Lead time for changes** | Time from commit to running in production | Lower is better |
| **Change failure rate** | Share of deployments that cause a failure needing remediation | Lower is better |
| **Time to restore service** | Time to recover from a production failure | Lower is better |

DORA's more recent research also emphasizes reliability and user-centric outcomes alongside these four measures, and the exact set and definitions have evolved over time, so verify against current DORA publications.

The change failure rate is:

$$\text{CFR} = \frac{N_{\text{failed}}}{N_{\text{deploys}}} \times 100\%$$

**Example**

A team makes 80 production deployments in a month, and 6 of them cause an incident or require a rollback or hotfix. Then $\text{CFR} = \frac{6}{80} \times 100\% = 7.5\%$. Track the trend over time. Comparing raw numbers between unrelated teams is misleading because definitions of "failure" differ.

**Key Points**

- Use metrics to **improve systems**, not to rank or punish individuals or teams. Metrics used as targets tend to be gamed (Goodhart's law).
- Measure outcomes (value delivered, reliability) as well as activity (deploy counts).

### Platform Engineering

#### Why Platform Engineering Emerged

As DevOps scaled, asking every product team to master cloud services, orchestration, security tooling, and pipelines created heavy **cognitive load** and duplicated effort. Platform engineering responds by providing shared, self-service capabilities so product teams can focus on business logic.

#### Internal Developer Platform Capabilities

| Capability | Description |
| --- | --- |
| **Service catalog** | Registry of services, owners, dependencies, documentation, and lifecycle status |
| **Software templates (scaffolding)** | Generate new services with pipeline, monitoring, and security preconfigured |
| **Self-service provisioning** | Request databases, queues, environments, and access without tickets |
| **Standardized CI/CD** | Reusable, maintained pipeline building blocks |
| **Environment management** | On-demand and ephemeral environments |
| **Secrets and identity** | Central, short-lived credential issuance |
| **Observability by default** | Pre-wired logging, metrics, tracing, and dashboards |
| **Policy and guardrails** | Automated compliance and security checks |
| **Cost and carbon visibility** | Per-service cost and resource reporting |
| **Documentation and developer portal** | A single entry point for docs, APIs, and runbooks |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Internal Developer Platform Layers (svg_diagram)</text>
<rect x="40" y="50" width="720" height="60" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="400" y="76" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Product Teams (platform customers)</text>
<text x="400" y="96" font-size="11" text-anchor="middle" fill="#1a1a1a">Build and run services using self-service and golden paths</text>
<rect x="40" y="130" width="720" height="70" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="400" y="156" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Developer Interface</text>
<text x="400" y="178" font-size="11" text-anchor="middle" fill="#1a1a1a">Portal | Service catalog | Templates | CLI | APIs</text>
<rect x="40" y="220" width="720" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="246" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Platform Capabilities</text>
<text x="400" y="268" font-size="11" text-anchor="middle" fill="#1a1a1a">CI/CD | GitOps | Environments | Secrets | Observability | Policy</text>
<rect x="40" y="310" width="720" height="70" rx="8" fill="#e1bee7" stroke="#6a1b9a" stroke-width="2" />
<text x="400" y="336" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Infrastructure and Cloud Services</text>
<text x="400" y="358" font-size="11" text-anchor="middle" fill="#1a1a1a">Compute | Networking | Storage | Managed services | Container platform</text>
<text x="400" y="410" font-size="11" text-anchor="middle" fill="#1a1a1a">The platform team owns the middle layers and treats them as a product</text>
</svg>

#### Platform as a Product

| Practice | Description |
| --- | --- |
| Identify customers | Treat internal developers as users, and research their needs |
| Define a roadmap | Prioritize by developer pain and organizational value |
| Provide golden paths, not golden cages | Make the supported route the easiest, while allowing justified exceptions |
| Measure adoption and satisfaction | Track usage, onboarding time, and developer feedback |
| Offer documentation and support | Treat support and onboarding as part of the product |
| Keep the thinnest viable platform | Avoid building what can be bought or reused |
| Fund a persistent team | Sustained ownership, not a one-off project |

#### Team Topologies

The **Team Topologies** model describes four team types and three interaction modes.

| Team type | Role |
| --- | --- |
| **Stream-aligned team** | Delivers a flow of work for a business area, such as a product or service |
| **Platform team** | Provides internal services that reduce stream-aligned teams' cognitive load |
| **Enabling team** | Helps other teams adopt capabilities, such as security or testing practices |
| **Complicated-subsystem team** | Owns a specialized component needing deep expertise |

Interaction modes are **collaboration**, **X-as-a-Service**, and **facilitating**. Mature platform teams aim to deliver mostly "X-as-a-Service", with temporary collaboration when new capabilities are being built.

#### Platform Maturity and Anti-Patterns

| Anti-pattern | Symptom | Remedy |
| --- | --- | --- |
| **Ticket-ops platform** | Requests still go through manual queues | Invest in self-service automation |
| **Mandated platform without value** | Teams work around it | Treat adoption as a product metric, and fix usability |
| **Over-engineered platform** | Large, slow-moving internal product no one asked for | Start thin, driven by real pain points |
| **Rebranded operations team** | Same gatekeeping under a new name | Change the interaction model to self-service |
| **No product management** | Features reflect platform team's interests | Assign product ownership and gather user feedback |
| **Lowest-common-denominator abstraction** | Teams cannot use needed provider features | Offer layered abstractions and escape hatches |
| **Tool sprawl inside the platform** | Many overlapping tools | Rationalize and publish an approved toolchain |

### Service Catalog as Code

A catalog entry that travels with the service keeps metadata current. This structure is illustrative and not a specific portal's schema.

`catalog-info.yaml`:

```yaml
services:
  - id: records-api
    owner: records-team
    lifecycle: production
    tier: 1
    repo: git.example.org/records/records-api
    slo_availability: 99.9
    runbook: docs/runbook.md
    depends_on: [identity-service]
  - id: identity-service
    owner: platform-team
    lifecycle: production
    tier: 1
    repo: git.example.org/platform/identity-service
    slo_availability: 99.95
    runbook: docs/runbook.md
    depends_on: []
  - id: report-builder
    owner: ""
    lifecycle: production
    tier: 3
    repo: git.example.org/finance/report-builder
    slo_availability: 99.0
    runbook: ""
    depends_on: [records-api, search-service]
```

`check_catalog.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys

import yaml


def validate(services: list[dict]) -> list[str]:
    errors: list[str] = []
    ids = {s["id"] for s in services}
    for s in services:
        if not s.get("owner"):
            errors.append(f"{s['id']}: missing owner")
        if s.get("tier", 3) <= 2 and not s.get("runbook"):
            errors.append(f"{s['id']}: tier {s['tier']} service needs a runbook")
        for dep in s.get("depends_on", []):
            if dep not in ids:
                errors.append(f"{s['id']}: unknown dependency {dep}")
    return errors


def main(path: str) -> int:
    with open(path, encoding="utf-8") as f:
        services = yaml.safe_load(f)["services"]
    errors = validate(services)
    if errors:
        print("\n".join(errors))
        return 1
    print("Service catalog is consistent.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

```text
report-builder: missing owner
report-builder: unknown dependency search-service
```

`report-builder` is tier 3, so the missing runbook is not flagged by this rule, though the owner and the unknown dependency are. Adding an owner and registering `search-service` (or removing the dependency) makes the script print `Service catalog is consistent.`

### Pipeline Performance and Cost

Slow pipelines reduce feedback value and waste compute. A simple model of pipeline duration with parallel jobs is:

$$T_{\text{pipeline}} = \sum_{s=1}^{S} \max_{j \in s}\left(t_{s,j}\right)$$

where stage $s$ contains jobs $j$ that run in parallel, and each stage lasts as long as its slowest job.

**Example**

A pipeline has three stages: build (4 min), test with jobs of 6, 9, and 3 minutes in parallel, and package (2 min). Then $T_{\text{pipeline}} = 4 + \max(6, 9, 3) + 2 = 15$ minutes. Running the tests serially would take $4 + (6 + 9 + 3) + 2 = 24$ minutes of elapsed time. Parallelism cuts wall-clock time, but total compute (resource-minutes) stays the same or rises, so the optimization to watch for cost and energy is **avoiding unnecessary work**: caching, running only affected tests, and skipping builds for documentation-only changes.

Approximate monthly compute for CI is:

$$R = N_{\text{runs}} \times t_{\text{avg}} \times c_{\text{runner}}$$

where $N_{\text{runs}}$ is the number of pipeline runs, $t_{\text{avg}}$ is the average runner time per run, and $c_{\text{runner}}$ is the cost (or energy) per runner-minute.

**Example**

With 6,000 runs per month, 20 runner-minutes each, and $0.008 per runner-minute: $6{,}000 \times 20 \times 0.008 = \$960$ per month. Cutting the average runner time by 30% through caching and test selection saves about $288 per month. These figures are illustrative.

### Governance and Operating Model

| Element | Description |
| --- | --- |
| **Ownership** | Every service and pipeline has a named owning team |
| **Standards and golden paths** | Documented, supported defaults for languages, pipelines, and deployment patterns |
| **Quality and security gates** | Automated, risk-based checks with defined thresholds and an exception process |
| **Change management** | Automated evidence (tests, approvals, scans) replaces manual change boards for low-risk, standard changes. [Inference] High-risk changes may still warrant human review depending on regulatory context. |
| **Segregation of duties** | Achieved through pipeline controls, protected branches, and approvals, which regulated environments often require |
| **Audit trail** | Pipeline logs, commit history, and deployment records retained per policy |
| **Access management** | Least privilege, short-lived credentials, and regular access reviews |
| **Platform governance** | Roadmap, intake process, and feedback loop between platform and product teams |
| **Skills and enablement** | Role-based training, communities of practice, and onboarding material |
| **Lifecycle management** | Criteria for retiring pipelines, repositories, and environments no longer in use |

In public-sector or other regulated settings, procurement rules, records and audit obligations, and data residency requirements may constrain tool choices and deployment practices. Verify the applicable rules.

### Adoption Roadmap

| Phase | Focus | Typical outputs |
| --- | --- | --- |
| 1. Baseline | Assess current delivery practice and measure lead time, frequency, failure rate, and recovery time | Value stream map, baseline metrics |
| 2. Foundations | Version control for everything, automated builds, basic test automation | Reliable CI on every change |
| 3. Automate delivery | Standard pipelines, artifact repository, automated deployment to non-production | Repeatable, auditable releases |
| 4. Shift security and quality left | Scanning, policy as code, quality gates | Controls embedded in pipelines |
| 5. Infrastructure as code and GitOps | Declarative environments, drift detection, ephemeral environments | Consistent, reproducible environments |
| 6. Observability and reliability | SLOs, tracing, alerting, incident practice | Measurable reliability and faster recovery |
| 7. Platform enablement | Service catalog, templates, self-service, golden paths | Reduced cognitive load, faster onboarding |
| 8. Continuous improvement | Metrics review, retrospectives, platform product roadmap | Sustained improvement |

Start with the constraint that limits flow the most. Often this is test automation, environment provisioning, or manual approval queues, not the build server.

### Sustainability Considerations

- **Avoid unnecessary pipeline runs.** Use path filters, test impact analysis, and concurrency cancellation so superseded runs stop.
- **Cache aggressively and wisely.** Dependency and layer caches reduce repeated downloads and compilation.
- **Right-size runners.** Match runner size to the job, and avoid always-on idle build agents. Autoscaled or on-demand runners reduce waste.
- **Ephemeral environments.** Create environments per change and destroy them promptly. Schedule or auto-expire non-production environments.
- **Efficient artifact retention.** Apply retention policies to images, logs, and build artifacts, since stored data has an ongoing footprint.
- **Test selection.** Run the full, expensive suites on a schedule or before release, and a fast targeted subset on each change.
- **Carbon-aware scheduling.** Deferrable jobs such as nightly builds and large test suites can be shifted to times or regions with lower grid carbon intensity, subject to data residency and latency constraints.
- **Platform visibility.** Expose per-service resource and cost data in the developer portal so teams can see and reduce waste.
- **Rebound risk.** Cheap, fast pipelines can encourage running more jobs than needed. Budgets and monitoring keep total consumption in check.

Operational emissions for CI workloads can be approximated as:

$$\text{Emissions} = E \times \text{PUE} \times CI$$

where $E$ is IT equipment energy (kWh), $\text{PUE}$ is Power Usage Effectiveness, and $CI$ is grid carbon intensity (kg CO₂e per kWh). Inputs for provider-run infrastructure are often estimated or aggregated, so results are approximate.

**Example**

CI runners use 1,200 kWh per month in a facility with PUE 1.4 and grid intensity of 0.4 kg CO₂e per kWh:

$$\text{Emissions} = 1{,}200 \times 1.4 \times 0.4 = 672 \text{ kg CO₂e per month}$$

Reducing wasted runs by 25% would lower this to about 504 kg CO₂e per month, assuming energy scales linearly with usage. Real scaling depends on runner idle behavior and utilization.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Tools without culture change | Pipelines exist but ownership remains siloed | Shared responsibility, blameless reviews, joint goals |
| Long-lived branches | Painful merges, late discovery of conflicts | Trunk-based development, short-lived branches, feature flags |
| Slow, flaky pipelines | Developers ignore or bypass the pipeline | Parallelize, cache, quarantine flaky tests, enforce a time budget |
| Manual release steps | Errors, delays, inconsistent releases | Automate and version the release procedure |
| Rebuilding per environment | "Works in staging, fails in production" | Build once, promote the same artifact with environment-specific configuration |
| Secrets in code or pipeline logs | Credential leaks | Secrets manager, secret scanning, masked logs, short-lived credentials |
| Over-privileged pipelines | A compromised pipeline can control production | Least privilege, isolated runners, protected pipeline definitions |
| Ignoring database changes | Deployments fail or cannot be rolled back | Backward-compatible migrations and expand-and-contract |
| Gates that block everything | Teams circumvent controls | Risk-based thresholds and a fast exception path |
| Vanity metrics | Gaming of deploy counts or coverage | Balance throughput with stability and outcome measures |
| Ticket-based platform | Platform is a bottleneck | Self-service APIs and templates |
| Mandating the platform without product thinking | Low adoption, shadow tooling | Gather feedback, measure adoption, fix pain points |
| No observability | Slow incident diagnosis after faster releases | SLOs, tracing, deploy markers, on-call practice |
| Environment sprawl | Rising cost and idle capacity | Ephemeral environments with auto-expiry and tagging |
| Neglecting pipeline maintenance | Outdated plugins and base images | Treat pipelines as code with owners, updates, and tests |

### Decision Checklist

1. All code, configuration, pipeline definitions, and infrastructure definitions are in version control.
2. Every change triggers an automated build and test, and the mainline is kept releasable.
3. Artifacts are built once, versioned, signed, and promoted across environments unchanged.
4. Automated tests follow a pyramid shape, and flaky tests are quarantined and fixed.
5. Security scanning, secret detection, and policy as code are embedded in pipelines with risk-based thresholds.
6. Deployment uses progressive strategies (canary, blue/green, feature flags) with automated rollback.
7. Infrastructure is defined as code, with drift detection and ephemeral non-production environments.
8. Observability, SLOs, error budgets, and incident practice are in place for each service.
9. DORA metrics or equivalent delivery measures are tracked and used for improvement, not ranking.
10. A service catalog, templates, and self-service capabilities reduce developer cognitive load.
11. The platform has product ownership, a roadmap, and adoption and satisfaction metrics.
12. Pipeline cost and energy are measured, and wasteful runs, idle runners, and stale environments are reduced.

**Conclusion**

DevOps, CI/CD, and platform engineering together turn software delivery into a reliable, repeatable, and measurable capability. DevOps provides the shared-ownership culture and feedback loops, CI/CD provides the automated path from commit to production, and platform engineering packages those capabilities into self-service golden paths so that every team does not have to rebuild them. The benefits of faster, safer change are conditional on strong test automation, embedded security, observability, and genuine product thinking for the platform. For digital maturity, the aim is a measurable, continuously improving delivery system with clear ownership and automated controls instead of heroic manual releases. For sustainability, the priorities are avoiding unnecessary pipeline work, right-sizing and auto-expiring infrastructure, controlling artifact and log retention, and scheduling deferrable work thoughtfully, while any environmental benefit should be treated as an estimate until measured.

**Related Topics**

- Trunk-based development and feature flag management
- Infrastructure as Code and GitOps
- Policy as code and admission control
- DevSecOps and software supply chain security (SLSA, SBOM)
- Site Reliability Engineering, SLOs, and error budgets
- DORA metrics and software delivery performance
- Observability with OpenTelemetry and distributed tracing
- Internal developer platforms and developer portals
- Team Topologies and platform team operating models
- Progressive delivery: canary, blue/green, and feature flags
- Microservices and composable architecture
- Legacy modernization and technical debt
- FinOps and cloud cost governance
- Green software engineering and carbon-aware computing