## Cloud Adoption and Migration Strategies


### Definition and Purpose

**Cloud adoption** is the organizational and technical program through which an enterprise moves from on-premises or hosted infrastructure toward using cloud services as a primary platform. **Cloud migration** is the subset of that program that relocates specific workloads, data, and applications into the cloud, or between clouds. **Migration strategies** are the standardized dispositions (commonly called the "R" frameworks) that decide *how* each workload is moved or transformed.

Adoption is broader than migration. It includes strategy, governance, security, skills, financial management, and operating model change. Treating it as a purely technical lift is a leading source of stalled programs.

**Key Points**

- Migration strategy is chosen **per workload**, not once for the whole portfolio.
- The cheapest and fastest strategy is rarely the best long-term outcome. The choice trades **speed, cost, risk, and modernization value**.
- Adoption succeeds or fails largely on **people, governance, and operating model**, not on tooling.
- Migration is not an end state. The benefits (agility, resilience, cost efficiency, lower waste) are realized through post-migration optimization.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How adoption and migration affect it |
| --- | --- |
| Digital maturity | Cloud platforms enable automation, elasticity, and managed services that raise the maturity of delivery and operations capabilities. |
| Modernization sequencing | Strategy selection links the application portfolio to a concrete roadmap of waves. |
| Cost transparency | Usage-based billing exposes real cost per workload, but only if tagging and allocation are in place. |
| Risk and resilience | Cloud regions and managed services can improve availability and recovery. [Inference] The improvement depends on architecture choices, and a rehosted workload does not automatically become resilient. |
| Sustainability | Retiring unused systems and consolidating onto efficient shared infrastructure can reduce energy and embodied-carbon impact. [Inference] Results depend on the baseline, provider efficiency, region energy mix, and post-migration right-sizing. |
| Technical debt | Migration is an opportunity to retire, replace, or refactor legacy debt, or a way to relocate it at a higher run cost. |

### Phases of Cloud Adoption

Major providers publish adoption frameworks (for example, the AWS Cloud Adoption Framework, the Microsoft Cloud Adoption Framework for Azure, and the Google Cloud Adoption Framework). Their names and structures differ, but they share a common lifecycle.

| Phase | Purpose | Typical outputs |
| --- | --- | --- |
| 1. Strategy and business case | Define why the organization is moving and what success means | Objectives, executive sponsorship, success metrics, high-level business case |
| 2. Assess and plan | Understand the current estate and decide dispositions | Application inventory, dependency maps, strategy per workload, wave plan |
| 3. Foundation (landing zone) | Build the governed environment workloads will land in | Account/subscription structure, identity, network, security baseline, tagging, guardrails |
| 4. Migrate and modernize | Move or transform workloads in waves | Migrated workloads, validated cutovers, runbooks |
| 5. Operate and optimize | Run, govern, and continuously improve | Cost optimization, performance tuning, security posture, FinOps reporting |

Phases overlap in practice. The landing zone, for example, is usually built iteratively alongside the first migration wave.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="800" height="220" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="220" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Cloud Adoption Lifecycle (svg_diagram)</text>
<rect x="10" y="70" width="140" height="70" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="80" y="100" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">1. Strategy</text>
<text x="80" y="118" font-size="11" text-anchor="middle" fill="#1a1a1a">Business case</text>
<rect x="170" y="70" width="140" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="240" y="100" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">2. Assess</text>
<text x="240" y="118" font-size="11" text-anchor="middle" fill="#1a1a1a">Plan and disposition</text>
<rect x="330" y="70" width="140" height="70" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="400" y="100" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">3. Foundation</text>
<text x="400" y="118" font-size="11" text-anchor="middle" fill="#1a1a1a">Landing zone</text>
<rect x="490" y="70" width="140" height="70" rx="8" fill="#e1bee7" stroke="#6a1b9a" stroke-width="2" />
<text x="560" y="100" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">4. Migrate</text>
<text x="560" y="118" font-size="11" text-anchor="middle" fill="#1a1a1a">Waves and cutover</text>
<rect x="650" y="70" width="140" height="70" rx="8" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="720" y="100" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">5. Optimize</text>
<text x="720" y="118" font-size="11" text-anchor="middle" fill="#1a1a1a">Operate and improve</text>
<line x1="150" y1="105" x2="168" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="310" y1="105" x2="328" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="470" y1="105" x2="488" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="630" y1="105" x2="648" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<path d="M720,140 L720,190 L80,190 L80,142" fill="none" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="400" y="182" font-size="11" text-anchor="middle" fill="#1a1a1a">Continuous improvement feeds back into strategy</text>
</svg>

### Migration Strategies (The "R" Frameworks)

The best-known framework originated with Gartner as the "5 Rs" and was extended by AWS to **6 Rs** (2016) and later widely cited as **7 Rs**. Microsoft uses a related set of terms (rehost, refactor, rearchitect, rebuild, replace). Names and counts differ by source, so confirm which taxonomy a given organization has adopted.

| Strategy | Also called | What changes | Effort | Modernization value | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Retire** | Decommission | Application is switched off | Very low | Eliminates cost and risk | Redundant, unused, or end-of-life systems |
| **Retain** | Revisit | Application stays where it is for now | None | None | Compliance constraints, recent investment, unresolved dependencies |
| **Rehost** | Lift and shift | Same software moved to cloud virtual machines | Low | Low | Fast data center exit, time-boxed migrations |
| **Relocate** | Hypervisor-level lift and shift | Platform-level move with no application change | Low | Low | Moving virtualized estates (for example, VMware-based) as a unit |
| **Replatform** | Lift, tinker, and shift | Targeted swaps to managed services, such as a managed database, with limited code change | Medium | Medium | Reducing operational burden without a rewrite |
| **Repurchase** | Replace, drop and shop | Move to a SaaS or commercial product | Medium (data and process change) | Medium–High | Commodity functions such as email, HR, CRM |
| **Refactor** | Rearchitect, rebuild | Redesign for cloud-native patterns (services, serverless, event-driven) | High | High | Differentiating applications needing scale and agility |

Whether *Retire* and *Retain* are counted as strategies depends on the taxonomy. They are included here because they are real dispositions that frequently apply to a large share of a portfolio.

**Key Points**

- Rehost is the **fastest** path but moves inefficiency to the cloud. Run costs often need follow-up optimization.
- Refactoring yields the highest long-term benefit but carries the highest cost, skill demand, and delivery risk.
- Replatforming is often a pragmatic middle ground.
- Retiring is the highest-return action per effort. Portfolio discovery regularly finds applications with little or no usage.

```mermaid
flowchart TD
    A[Application in portfolio] --> B{Still needed by the business?}
    B -- No --> R1[Retire]
    B -- Yes --> C{Blocked by compliance, latency, or unresolved dependency?}
    C -- Yes --> R2[Retain]
    C -- No --> D{Commodity SaaS product meets the need?}
    D -- Yes --> R3[Repurchase]
    D -- No --> E{Strategic or needs cloud-native scale and agility?}
    E -- Yes --> R4[Refactor]
    E -- No --> F{Benefit from managed services with small change?}
    F -- Yes --> R5[Replatform]
    F -- No --> G{Entire virtualized estate moves as a unit?}
    G -- Yes --> R6[Relocate]
    G -- No --> R7[Rehost]
```

### Assessment and Discovery

Good decisions require an accurate inventory. Assessment typically covers:

1. **Application inventory**: name, owner, business capability supported, users, lifecycle stage, technology stack, licensing.
2. **Dependency mapping**: network flows, shared databases, integrations, batch jobs, and authentication dependencies. Hidden dependencies are a leading cause of failed cutovers.
3. **Technical fitness**: operating system and runtime versions, vendor support status, performance profile, statefulness, and licensing constraints (some licenses restrict virtualization or cloud use).
4. **Business criticality**: availability targets, recovery objectives, regulatory obligations, and data classification.
5. **Utilization and cost baseline**: actual CPU, memory, storage, and network use versus provisioned capacity, plus total cost of ownership for the current environment.
6. **Data gravity**: data volume and transfer constraints that influence what must move together.

Discovery tooling can automate parts of this (agent-based or agentless scanning, configuration management databases, network flow analysis), but automated results need human validation. [Inference] Inventories compiled only from a CMDB are commonly incomplete.

### Disposition Scoring

A weighted scoring model supports consistent, defensible strategy choices. Let each workload $w$ be scored 1–5 on benefit and difficulty factors, then normalized to 0–1:

$$V_w = \alpha\,\tilde{B}_w + \beta\,\tilde{U}_w + \gamma\,\tilde{R}_w - \delta\,\tilde{D}_w$$

where $\tilde{B}_w$ is business value, $\tilde{U}_w$ is urgency (for example, end-of-support or contract expiry), $\tilde{R}_w$ is risk reduction, $\tilde{D}_w$ is migration difficulty, and $\alpha + \beta + \gamma + \delta = 1$ are weights set as policy. Higher $V_w$ indicates an earlier wave candidate.

**Example**

Two workloads, with $\alpha = 0.35$, $\beta = 0.25$, $\gamma = 0.15$, $\delta = 0.25$:

| Workload | $\tilde{B}$ | $\tilde{U}$ | $\tilde{R}$ | $\tilde{D}$ |
| --- | --- | --- | --- | --- |
| Records portal | 0.8 | 0.6 | 0.6 | 0.4 |
| Legacy payroll batch | 0.6 | 0.9 | 0.8 | 0.8 |

$$V_{\text{portal}} = 0.35(0.8) + 0.25(0.6) + 0.15(0.6) - 0.25(0.4) = 0.28 + 0.15 + 0.09 - 0.10 = 0.42$$



$$V_{\text{payroll}} = 0.35(0.6) + 0.25(0.9) + 0.15(0.8) - 0.25(0.8) = 0.21 + 0.225 + 0.12 - 0.20 = 0.355$$

The records portal ranks earlier under these weights. [Inference] Scores are a discussion aid, not an objective result, and the weights should be validated with stakeholders before use.

### Landing Zone and Foundation

A **landing zone** is a pre-configured, governed cloud environment into which workloads are migrated. Building it first avoids inconsistent, unsecured environments created ad hoc.

| Domain | Typical design decisions |
| --- | --- |
| Identity and access | Central identity provider, federation, role-based access, least privilege, privileged access controls |
| Account / subscription structure | Hierarchy separating environments, business units, and shared services |
| Network | Topology (hub-and-spoke is a common pattern), connectivity to on-premises (VPN or dedicated links), segmentation, DNS, egress control |
| Security baseline | Encryption defaults, key management, logging, threat detection, vulnerability management |
| Governance and policy | Policy-as-code guardrails, allowed regions and services, tagging standards |
| Cost management | Budgets, alerts, cost allocation tags, showback or chargeback |
| Observability | Central logging, metrics, tracing, alerting |
| Resilience | Backup, disaster recovery patterns, multi-zone or multi-region strategy |

#### Example: Policy-as-Code Tagging Rule

An illustrative Open Policy Agent (Rego) rule that rejects a planned resource lacking mandatory tags. The input shape shown is a simplified assumption, and real plan formats vary by tool and version.

```rego
package cloud.tagging

required_tags := {"owner", "cost_center", "environment"}

deny[msg] {
    resource := input.resources[_]
    missing := required_tags - {tag | resource.tags[tag]}
    count(missing) > 0
    msg := sprintf("%s is missing required tags: %v", [resource.name, missing])
}
```

**Output**

For a resource named `vm-records-01` that has only the `owner` tag, the rule produces a message listing the missing tags `cost_center` and `environment`, and the pipeline can be configured to block deployment.

### Migration Execution

#### Wave Planning

Waves group workloads that can be migrated together, ordered by dependency, risk, and value.

| Wave | Typical content | Purpose |
| --- | --- | --- |
| Pilot | One or two low-risk, representative workloads | Validate the landing zone, tooling, and runbooks; build team confidence |
| Early waves | Low-complexity, low-criticality workloads | Build velocity and refine process |
| Middle waves | Core business applications with moderate dependencies | Deliver bulk of the value |
| Late waves | Complex, tightly coupled, or highly regulated systems | Apply lessons learned with mature capability |

Workloads that depend on each other, or share a database, generally must be placed in the same wave or sequenced carefully.

#### Cutover Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| Big bang | Switch all users at once during a window | Simple to reason about, but high risk and hard to roll back |
| Phased / canary | Shift a portion of traffic or users progressively | Lower risk, more complex routing |
| Parallel run | Run old and new in parallel and compare | High confidence, higher cost and data synchronization effort |
| Blue/green | Maintain two environments and switch traffic between them | Fast rollback, requires duplicate capacity temporarily |

#### Data Migration Patterns

- **Offline bulk transfer**: physical or network bulk copy, suitable for very large datasets when downtime is acceptable.
- **Online replication**: continuous replication with a short final cutover, suitable for minimizing downtime.
- **Change data capture (CDC)**: stream ongoing changes from the source database to the target until cutover.
- **Dual write / strangler**: gradually shift functionality and data ownership to new components.

The achievable duration of a transfer can be estimated as:

$$T = \frac{S}{B \times \eta}$$

where $S$ is the data size in bits, $B$ is the link bandwidth in bits per second, and $\eta$ is an efficiency factor (0–1) accounting for protocol overhead, contention, and throttling.

**Example**

Moving 50 TB over a 1 Gbps link at 70% efficiency. Using decimal units, $S = 50 \times 10^{12} \times 8 = 4 \times 10^{14}$ bits:

$$T = \frac{4 \times 10^{14}}{10^{9} \times 0.7} \approx 5.71 \times 10^{5} \text{ seconds} \approx 6.6 \text{ days}$$

This is an idealized estimate and real durations vary with network conditions, source system load, and tooling. Where transfer time is unacceptable, offline physical transfer appliances or higher-capacity links may be considered.

#### Validation Checklist

1. Functional and integration tests pass in the target environment.
2. Performance baseline meets or exceeds the source.
3. Security controls, logging, and backups are verified.
4. Identity, secrets, and certificates are migrated and rotated where required.
5. Monitoring and alerting are active and routed to the right owners.
6. Rollback procedure is documented and rehearsed.
7. Data integrity is verified (row counts, checksums, reconciliation).
8. Business owner signs off before the source is decommissioned.

### Migration Wave Tracker as Code

Tracking the portfolio as structured data allows validation and reporting.

**Example**

`portfolio.yaml`:

```yaml
workloads:
  - id: APP-001
    name: Records Portal
    strategy: replatform
    wave: 1
    depends_on: []
  - id: APP-002
    name: Records Database
    strategy: replatform
    wave: 1
    depends_on: []
  - id: APP-003
    name: Payroll Batch
    strategy: refactor
    wave: 2
    depends_on: [APP-002]
  - id: APP-004
    name: Legacy Reporting
    strategy: retire
    wave: 1
    depends_on: []
  - id: APP-005
    name: HR Suite
    strategy: repurchase
    wave: 3
    depends_on: [APP-003]
```

`check_waves.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys
from collections import Counter

import yaml

VALID_STRATEGIES = {
    "retire", "retain", "rehost", "relocate",
    "replatform", "repurchase", "refactor",
}


def load(path: str) -> list[dict]:
    with open(path, encoding="utf-8") as f:
        return yaml.safe_load(f)["workloads"]


def validate(workloads: list[dict]) -> list[str]:
    errors: list[str] = []
    by_id = {w["id"]: w for w in workloads}
    if len(by_id) != len(workloads):
        errors.append("Duplicate workload IDs found")
    for w in workloads:
        if w["strategy"] not in VALID_STRATEGIES:
            errors.append(f"{w['id']}: invalid strategy '{w['strategy']}'")
        for dep_id in w.get("depends_on", []):
            dep = by_id.get(dep_id)
            if dep is None:
                errors.append(f"{w['id']}: unknown dependency {dep_id}")
            elif dep["wave"] > w["wave"]:
                errors.append(
                    f"{w['id']} (wave {w['wave']}) depends on "
                    f"{dep_id} (wave {dep['wave']}), which migrates later"
                )
    return errors


def main(path: str) -> int:
    workloads = load(path)
    errors = validate(workloads)
    if errors:
        print("\n".join(errors))
        return 1
    print("Strategy distribution:")
    for strategy, count in sorted(Counter(w["strategy"] for w in workloads).items()):
        print(f"  {strategy:<12} {count}")
    print("Wave plan is consistent.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

With the sample file above, `APP-005` (wave 3) depends on `APP-003` (wave 2), and `APP-003` (wave 2) depends on `APP-002` (wave 1). All dependencies migrate in an earlier or equal wave, so the script prints:

```text
Strategy distribution:
  refactor     1
  replatform   2
  repurchase   1
  retire       1
Wave plan is consistent.
```

If `APP-003` were moved to wave 1, its dependency on `APP-002` would still be satisfied, but moving `APP-002` to wave 2 would cause the script to report that `APP-003` depends on a workload that migrates later.

### Operating Model and Organizational Change

Technology migration without operating model change usually underdelivers.

| Area | Key practices |
| --- | --- |
| Sponsorship and governance | Executive sponsor, a steering group, and a clear decision-rights model |
| Cloud Center of Excellence (CCoE) | A cross-functional team that sets standards, patterns, and guardrails and supports delivery teams |
| Skills and training | Role-based training, certification paths, and hands-on labs |
| Delivery model | DevOps and platform engineering practices, CI/CD pipelines, infrastructure as code |
| Roles and responsibilities | Product ownership for workloads, a defined shared responsibility model |
| Change management | Communication plan, stakeholder engagement, and support for impacted staff |
| Procurement and vendor management | Cloud-ready contracting, commitment-based discounts, and exit terms |

### FinOps and Cost Governance

**FinOps** is the practice of bringing financial accountability to variable cloud spending. It is commonly described in three iterative stages: **Inform** (visibility and allocation), **Optimize** (rates and usage), and **Operate** (continuous governance).

Common levers:

- **Right-sizing**: match instance size to actual utilization.
- **Scheduling**: stop non-production resources outside working hours.
- **Commitment-based pricing**: reserved capacity or savings plans for steady workloads. The terms and discounts vary by provider.
- **Storage tiering and lifecycle policies**: move cold data to cheaper tiers or delete it.
- **Architecture changes**: adopt managed or serverless services where they reduce cost.
- **Data transfer awareness**: egress and cross-region transfer can be a significant cost line.

A simple comparison of on-premises and cloud costs over $n$ years can be framed as:

$$\Delta = \sum_{t=1}^{n}\frac{C^{\text{on-prem}}_t - C^{\text{cloud}}_t}{(1+r)^t} - C_{\text{migration}}$$

where $C_t$ are annual run costs (including labor, facilities, licensing, and refresh), $r$ is the discount rate, and $C_{\text{migration}}$ is the one-time migration cost. A positive $\Delta$ indicates a net saving. [Inference] Estimates of $C^{\text{on-prem}}_t$ are frequently understated because shared facility and labor costs are hard to allocate, so sensitivity analysis is advisable.

### Security and Compliance in Migration

- **Shared responsibility**: document which controls the provider operates and which the customer must implement for each service.
- **Data classification and residency**: confirm that data location and processing meet legal and policy requirements before moving it.
- **Identity first**: establish identity federation, multi-factor authentication, and least-privilege roles before workloads arrive.
- **Encryption and key management**: define ownership and rotation of keys.
- **Secure configuration baselines**: automate checks to detect misconfiguration, which is a common cause of cloud incidents. [Inference] Its relative share varies by report and year.
- **Logging and detection**: centralize audit logs and enable threat detection from day one.
- **Regulatory evidence**: capture and retain evidence needed for audits, including provider attestation reports as inputs.
- **Decommissioning**: securely wipe or dispose of on-premises data and media after validation.

### Sustainability Considerations

- **Retire first**: Decommissioning unused systems removes their energy use entirely, regardless of where they would have run.
- **Right-size after moving**: Rehosted workloads are often over-provisioned. Scheduled shutdown and right-sizing reduce idle energy use.
- **Region selection**: Regions differ in grid carbon intensity. Provider tools for carbon reporting vary in methodology, so treat figures as estimates.
- **Managed and serverless services**: Higher abstraction can improve utilization across tenants. [Inference] The benefit depends on workload patterns and provider efficiency.
- **Data minimization**: Migrate only the data that is needed, and apply retention policies to avoid storing redundant copies.
- **Hardware lifecycle**: Data center exit changes hardware refresh and disposal. Plan for responsible reuse or recycling of retired equipment.
- **Rebound risk**: Easy provisioning can increase total consumption if governance and budgets are weak.

Operational emissions for a workload can be approximated as:

$$\text{Emissions} = E \times \text{PUE} \times CI$$

where $E$ is IT equipment energy (kWh), $\text{PUE}$ is Power Usage Effectiveness, and $CI$ is grid carbon intensity (kg CO₂e per kWh). Inputs for provider-run infrastructure are often estimated or aggregated, so results are approximate.

### Success Metrics

| Category | Example metrics |
| --- | --- |
| Delivery | Percentage of portfolio migrated, wave schedule adherence, cutover success rate |
| Cost | Cost per workload, cloud spend vs. forecast, percentage of spend tagged and allocated, committed-spend utilization |
| Performance and reliability | Availability, latency, incident count, recovery time against objectives |
| Security | Percentage of resources compliant with baseline, mean time to remediate findings |
| Agility | Deployment frequency, lead time for changes |
| Sustainability | Estimated emissions per workload, idle resource percentage, number of applications retired |
| People | Training completion, skills coverage, team satisfaction |

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Lift and shift with no optimization | Cloud bill exceeds on-premises run cost | Plan right-sizing and follow-up replatforming as part of the program |
| Incomplete discovery | Cutover fails from unknown dependencies | Combine automated discovery with owner interviews and traffic analysis |
| No landing zone | Inconsistent, insecure, hard-to-govern environments | Establish the foundation before the first production wave |
| Neglecting skills and operating model | Slow delivery, incidents, resistance | Fund training, a CCoE, and change management |
| Underestimating data transfer | Missed cutover windows and egress surprises | Estimate volumes and durations early, test transfer paths |
| Over-ambitious refactoring | Budget overruns and long delays | Reserve refactoring for workloads where the value justifies it |
| Weak cost governance | Unexpected spend, orphaned resources | Enforce tagging, budgets, and regular FinOps reviews |
| Ignoring licensing | Compliance exposure or unexpected cost | Review license terms for cloud and virtualization use before migrating |
| Treating migration as finished at cutover | Benefits never realized | Budget for post-migration optimization and operations |
| Vendor lock-in left unexamined | Costly exit later | Document portability, exit paths, and use of proprietary features |

### Governance and Decision Checklist

1. Business case and success metrics approved by the sponsor.
2. Inventory validated, with dependencies mapped and owners confirmed.
3. A disposition (strategy) recorded for every workload, with rationale.
4. Landing zone approved by security, networking, and compliance stakeholders.
5. Pilot completed with lessons captured.
6. Wave plan, rollback plans, and communication plan agreed.
7. Cost allocation and FinOps reporting in place before the first production cutover.
8. Post-migration optimization and decommissioning tasks scheduled and funded.

**Conclusion**

Cloud adoption is a staged program that combines strategy, assessment, a governed foundation, wave-based migration, and sustained optimization. Migration strategies, from retiring and retaining through rehosting, replatforming, repurchasing, and refactoring, let an organization match effort to the value and constraints of each workload instead of applying one approach everywhere. For digital maturity, the goal is to use migration to reduce technical debt and build repeatable engineering and governance capability. For sustainability, the largest and most reliable gains usually come from retiring unused systems, right-sizing after migration, and operating with disciplined cost and resource governance, while claims about environmental benefit should be treated as estimates until measured.

**Related Topics**

- Cloud service models (IaaS, PaaS, SaaS, Serverless)
- Cloud deployment models and multi-cloud strategy
- Application portfolio management and the TIME model
- Landing zone design and cloud governance frameworks
- Infrastructure as Code and policy as code
- FinOps and cloud cost optimization
- Business capability modeling for migration prioritization
- Strangler fig pattern and incremental modernization
- Disaster recovery and business continuity in the cloud
- Green software engineering and cloud carbon accounting