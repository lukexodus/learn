## Scaling from Pilot to Production


### Overview

**Scaling from pilot to production** is the transition from a limited, time-boxed experiment to a fully supported, funded, and governed operational service used by the whole target population. It covers more than "turning on more users". It is a program of work across technology, data, people, process, finance, and sustainability.

Two terms are used throughout:

- **Pilot:** a limited, real-world deployment with real users and real data, designed to test whether a change delivers value, is adopted, and can be operated. Its output is evidence and a scale, iterate, pivot, or stop decision.
- **Production:** the state in which a service is operated against committed service levels, with named owners, funded run costs, support, security controls, monitoring, and a defined lifecycle.

In the context of **digital maturity and sustainability**, scaling matters for four reasons:

- **Maturity:** capabilities only raise organizational maturity once they are reliably operated and embedded in daily work, not while they exist as isolated pilots.
- **Value:** benefits are realized at scale. A pilot that is never scaled delivers learning but little organizational value.
- **Environmental footprint:** energy use, hardware, and emissions grow with scale, and decisions made at scale (right-sizing, decommissioning legacy systems, avoiding long parallel runs) dominate the lifetime footprint.
- **Durability:** a service that is not funded, owned, and maintained after rollout decays, which wastes both money and resources.

| Aspect | Pilot | Production |
| --- | --- | --- |
| Purpose | Learn and prove | Deliver and sustain |
| Users | Small, selected group | All eligible users |
| Support | Project team, often informal | Defined support tiers and service levels |
| Availability target | Best effort | Committed service level objective |
| Data | Sample or limited real data | Full data with governance and retention |
| Security | Reduced, risk-accepted | Full controls, reviewed and audited |
| Funding | Project budget | Operating budget plus lifecycle funding |
| Ownership | Project manager | Business service owner |
| Failure tolerance | High | Low, with rollback and recovery |
| Footprint | Small, often dedicated hardware | Optimized, shared, measured |

**Key Points**

- Pilot success does not imply production readiness. A pilot proves value and feasibility, while production requires reliability, operability, security, support, and funding.
- Scaling is a set of coordinated workstreams (technical hardening, data migration, change management, support design, financial planning, sustainability), not one project phase.
- Benefits scale non-linearly. Adoption, support load, and cost all change shape at scale, so pilot results must be adjusted before extrapolating.
- A defined rollout strategy with gates, rollback paths, and hypercare reduces risk far more than an optimistic cutover date.
- Retiring the legacy system and any pilot-only assets is part of the scale-up, since leaving both running increases cost and footprint.

---

### Why Scaling Is a Different Problem

Pilots are intentionally forgiving. They run with enthusiastic users, extra support from the project team, hand-tuned configurations, and relaxed controls. Production removes all of that. The gap between the two is where many programs stall, a pattern often called **pilot purgatory** (pilots that never reach a scale-or-stop decision or never convert into services).

| Pilot Condition | What Changes in Production | Consequence if Ignored |
| --- | --- | --- |
| Volunteers and champions | Typical and reluctant users | Adoption lower than measured |
| Project team on call | Support staff with defined hours and skills | Slow incident response |
| Single instance or manual steps | Redundancy and automation | Outages, error-prone operations |
| Anonymized or limited data | Full, messy, sensitive data | Quality and privacy problems |
| Ad-hoc integrations | Versioned, monitored, resilient integrations | Cascading failures |
| Free or trial licensing | Commercial terms and volume pricing | Surprise cost at scale |
| Short duration | Years of operation and change | Technical debt, skills loss |
| No legacy retirement | Dual running | Cost and energy of two systems |
| Attention and novelty | Routine and competing priorities | Fading usage |

The scaling effort should be planned and budgeted as its own program. A common planning error is to assume it costs only the incremental licenses.

---

### The Scaling Lifecycle

```mermaid
flowchart TD
    A["Pilot Gate Decision: Scale"] --> B["Re-baseline Business Case with Pilot Evidence"]
    B --> C["Production Architecture Hardening"]
    B --> D["Operating Model and Support Design"]
    B --> E["Data Migration and Integration Plan"]
    B --> F["Change, Training and Adoption Plan"]
    C --> G["Production Readiness Review"]
    D --> G
    E --> G
    F --> G
    G --> H{"Go or No-Go"}
    H -->|No-Go| I["Remediate Gaps"]
    I --> G
    H -->|Go| J["Wave Rollout with Hypercare"]
    J --> K{"Wave exit criteria met?"}
    K -->|Yes, more waves| J
    K -->|No| L["Pause, Fix, or Roll Back"]
    L --> G
    K -->|Yes, final wave| M["Transition to Business as Usual"]
    M --> N["Decommission Legacy and Pilot Assets"]
    N --> O["Post-Implementation Review and Benefits Tracking"]
```

| Stage | Key Activities | Primary Outputs |
| --- | --- | --- |
| Re-baseline | Update costs and benefits with pilot data | Revised business case, benefits register |
| Harden | Redundancy, security, performance, automation | Production architecture, test evidence |
| Operating model | Support tiers, runbooks, ownership | Service description, support model |
| Data and integration | Migration, quality remediation, interfaces | Migration plan, reconciliation reports |
| Change and adoption | Training, communications, champions | Training plan, adoption targets |
| Readiness review | Evidence-based go/no-go | Signed readiness record |
| Wave rollout | Controlled expansion with hypercare | Wave exit reports |
| Transition | Handover to service owner | Operational ownership confirmed |
| Decommission | Retire legacy and pilot resources | Disposal and closure evidence |
| Review | Measure benefits, capture lessons | Post-implementation review |

---

### Re-baselining the Business Case with Pilot Evidence

A **business case** is the structured justification of an investment, and **benefits realization** is the discipline of measuring and delivering the benefits it promised. At the scale decision, the case must be rebuilt from pilot evidence, replacing earlier assumptions with measured values.

#### Adjusting Pilot Results for Scale

Pilot benefits should not be multiplied by population size without adjustment:

$$B_{\text{scale}}(t) = b_{\text{adopter}} \cdot N_{\text{eligible}} \cdot A(t) \cdot \phi$$

| Symbol | Meaning |
| --- | --- |
| $b_{\text{adopter}}$ | Measured benefit per adopting user per period in the pilot |
| $N_{\text{eligible}}$ | Number of eligible users at full rollout |
| $A(t)$ | Adoption rate over time, from 0 to 1 |
| $\phi$ | Effectiveness factor, between 0 and 1, reflecting weaker support, less enthusiasm, and less favorable conditions than the pilot |

Treat $A(t)$ and $\phi$ as separate uncertainties. Pilot adoption data informs $A(t)$, and the difference between pilot support intensity and planned production support informs $\phi$. [Inference] There is no universal value for $\phi$, so show the business case at several values.

#### Adoption Curves

Adoption in a scaled rollout often follows an S-shaped curve. A logistic function is a common model:

$$A(t) = \frac{K}{1 + e^{-k\,(t - t_0)}}$$

$K$ is the adoption plateau (less than or equal to 1), $k$ is the growth rate, and $t_0$ is the midpoint time. With $K = 0.85$, $k = 0.5$ per week, and $t_0 = 8$ weeks, the curve gives:

| Week | 0 | 4 | 8 | 12 | 16 |
| --- | --- | --- | --- | --- | --- |
| Adoption $A(t)$ | 1.5% | 10.1% | 42.5% | 74.9% | 83.5% |

[Inference] Fit $K$, $k$, and $t_0$ to pilot adoption data and treat the fitted values as assumptions to be re-estimated at each rollout wave. Adoption is also shaped by mandates and by whether the legacy process is formally retired, which a logistic curve does not capture.

#### Items to Update at the Scale Decision

- Cost model: replace estimates with measured pilot costs, including all support effort the project team provided informally.
- Benefits register: re-baseline each benefit, owner, target, and measurement method, and remove benefits the pilot did not confirm.
- Risk register: add risks revealed by the pilot, such as data quality or integration fragility.
- Sensitivity and break-even analysis: recompute the minimum adoption or benefit realization at which the investment still pays back.
- Funding route: confirm that run costs are in an operating budget, not only a project budget.

---

### Dimensions of Scale

"Scale" can mean several different things, and each needs separate planning:

| Dimension | Meaning | Example | Main Concern |
| --- | --- | --- | --- |
| Scale up (volume) | More load on the same service | 40 to 3,000 users | Performance, capacity |
| Scale out (reach) | More sites, departments, or locations | One office to all offices | Variation, change management |
| Scale across (use cases) | Reuse the platform for additional processes | Routing then approvals then archiving | Configuration, governance |
| Scale deep (functionality) | More integrations and features | Add analytics and reporting | Architecture, data |
| Scale in time (longevity) | Operate for years | Multi-year run | Maintainability, skills, funding |

Plan each dimension explicitly. A rollout can succeed on volume while failing on reach because different departments have different processes, data, and attitudes.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img" aria-label="Phased rollout from pilot to full production with go/no-go gates">
<title>Phased Rollout with Go/No-Go Gates (svg_diagram)</title>
<rect x="0" y="0" width="780" height="340" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Phased Rollout with Go/No-Go Gates (svg_diagram)</text>
<rect x="20" y="60" width="130" height="100" fill="#e5e7eb" stroke="#6b7280" />
<text x="85" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Pilot</text>
<text x="85" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">~40 users</text>
<text x="85" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Real data</text>
<text x="85" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Limited scope</text>
<rect x="215" y="60" width="130" height="100" fill="#dbeafe" stroke="#1d4ed8" />
<text x="280" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Wave 1</text>
<text x="280" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">~150 users</text>
<text x="280" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Hypercare</text>
<text x="280" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Tuning</text>
<rect x="410" y="60" width="130" height="100" fill="#dcfce7" stroke="#15803d" />
<text x="475" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Wave 2</text>
<text x="475" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">~400 users</text>
<text x="475" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Hypercare</text>
<text x="475" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Support at scale</text>
<rect x="605" y="60" width="130" height="100" fill="#fef9c3" stroke="#a16207" />
<text x="670" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Wave 3</text>
<text x="670" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Remaining users</text>
<text x="670" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Legacy retired</text>
<text x="670" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Handover to BAU</text>
<line x1="150" y1="110" x2="164" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<polygon points="182,92 200,110 182,128 164,110" fill="#ffffff" stroke="#374151" stroke-width="2" />
<text x="182" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111827">G1</text>
<line x1="200" y1="110" x2="214" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="345" y1="110" x2="359" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<polygon points="377,92 395,110 377,128 359,110" fill="#ffffff" stroke="#374151" stroke-width="2" />
<text x="377" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111827">G2</text>
<line x1="395" y1="110" x2="409" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="540" y1="110" x2="554" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<polygon points="572,92 590,110 572,128 554,110" fill="#ffffff" stroke="#374151" stroke-width="2" />
<text x="572" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111827">G3</text>
<line x1="590" y1="110" x2="604" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />

<text x="85" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="`#374151`">Exit criteria</text>

<text x="85" y="206" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Value + guardrails met</text>

<text x="85" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Scale decision recorded</text>

<text x="280" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="`#374151`">Exit criteria</text>

<text x="280" y="206" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Adoption ≥ 60%</text>

<text x="280" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Incidents within SLO</text>

<text x="475" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="`#374151`">Exit criteria</text>

<text x="475" y="206" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Adoption ≥ 70%</text>

<text x="475" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Support load stable</text>

<text x="670" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="`#374151`">Exit criteria</text>

<text x="670" y="206" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Benefits tracking live</text>

<text x="670" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111827`">Owner accepts service</text>

<rect x="20" y="245" width="715" height="40" fill="#fef2f2" stroke="#b91c1c" />
<text x="377" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Rollback path tested before every gate · Parallel run time-boxed · Energy and cost telemetry live from Wave 1</text>
<text x="377" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">G = go/no-go gate against the production readiness checklist and wave KPIs</text>
<line x1="20" y1="315" x2="735" y2="315" stroke="#374151" stroke-width="2" marker-end="url(#arrow2)" />
<text x="20" y="332" font-family="sans-serif" font-size="11" fill="#374151">Time and scope increase left to right; user counts and thresholds are illustrative</text>
</svg>

---

### Production Readiness

**Production readiness** is the verified state in which a service can be operated reliably, securely, and sustainably at its intended scale. It is assessed through a **production readiness review (PRR)**: an evidence-based checkpoint, usually chaired by the service owner and an independent technical authority.

#### Hardening: From Pilot Shortcuts to Production Controls

| Pilot Shortcut | Production Requirement |
| --- | --- |
| Shared or administrator accounts | Individual accounts, single sign-on, role-based access, least privilege |
| Anonymized or sample data | Real data with data protection controls, classification, and retention rules |
| Single instance | Redundancy, health checks, automatic recovery |
| Manual deployment | Automated build and release pipeline, infrastructure as code, repeatable environments |
| No monitoring | Metrics, logs, traces, alerting, dashboards |
| No backup, or untested backup | Scheduled backups with restore tested against recovery objectives |
| Hard-coded configuration and secrets | Managed configuration and secrets, separated environments |
| Ad-hoc integrations | Versioned interfaces with retries, idempotency, and monitoring |
| No load testing | Load, stress, and soak testing against projected peaks |
| Trial or free-tier licensing | Commercial agreement with service levels, support terms, and exit clauses |
| Informal knowledge | Documentation, runbooks, architecture records |
| No audit trail | Audit logging suitable for accountability and records requirements |

#### Reliability and Service Level Objectives

A **service level objective (SLO)** is a measurable reliability target (for example, availability or latency) that the service owner commits to. A **service level agreement (SLA)** is the contractual or formal version, often with consequences when missed.

$$A = \frac{MTBF}{MTBF + MTTR}$$

$MTBF$ is mean time between failures and $MTTR$ is mean time to restore. Availability improves either by failing less often or by recovering faster, and in practice reducing $MTTR$ is usually the more controllable lever.

$$\text{Allowed downtime} = (1 - A_{\text{SLO}}) \times T$$

For a 30-day period ($T = 43{,}200$ minutes):

| Availability Target | Allowed Downtime per 30 Days |
| --- | --- |
| 99% | 432 min (7.2 hours) |
| 99.5% | 216 min (3.6 hours) |
| 99.9% | 43.2 min |
| 99.95% | 21.6 min |
| 99.99% | 4.32 min |

The allowed downtime is the **error budget**. If the budget is consumed, the team prioritizes reliability work over new features until it recovers.

Component availabilities combine as follows (assuming independent failures, which is often optimistic):

$$A_{\text{series}} = \prod_i A_i, \qquad A_{\text{parallel}} = 1 - \prod_i (1 - A_i)$$

**Example:** three components in series, each 99.9% available, give $0.999^3 \approx 0.9970$, or about 99.70%, which allows roughly 129 minutes of downtime per 30 days. Two redundant replicas, each 99.5% available, give $1 - 0.005^2 = 0.999975$, or about 99.9975%. [Inference] Real systems have shared dependencies (network, power, identity provider, deployment mistakes), so the true figure is lower than the independent-failure calculation suggests.

Set SLOs from user needs, not from technical aspiration. A back-office document workflow used during business hours rarely justifies the cost and footprint of 99.99% availability.

Two recovery objectives complement availability:

| Objective | Definition | Question It Answers |
| --- | --- | --- |
| RPO (recovery point objective) | Maximum acceptable data loss, measured in time | How much recent work can we afford to lose? |
| RTO (recovery time objective) | Maximum acceptable time to restore service | How long can users be without it? |

Backups and restore procedures must be **tested** against RPO and RTO. An untested backup is an assumption, not a control.

#### Capacity and Performance Planning

**Little's Law** links concurrency, arrival rate, and time in system for a stable system:

$$L = \lambda \, W$$

$L$ is the average number of requests in the system (concurrency), $\lambda$ is the arrival rate, and $W$ is the average time each request spends in the system. For example, 20 requests per second with 1.2 seconds of processing each implies about 24 requests in flight at once.

Capacity should be planned for peak load, not average load, with headroom for failure of one instance. Average response time rises sharply as utilization approaches 100%. Under a simple single-server queueing model (M/M/1), with utilization $\rho_u = \lambda / \mu$ (where $\mu$ is the service rate):

$$W = \frac{1/\mu}{1 - \rho_u}$$

| Utilization $\rho_u$ | Time in system relative to service time |
| --- | --- |
| 0.5 | 2× |
| 0.7 | 3.3× |
| 0.8 | 5× |
| 0.9 | 10× |

[Inference] Real systems differ from the M/M/1 model, but the qualitative lesson holds. Designing for sustained utilization of roughly 50-70% is a common rule of thumb that balances responsiveness against waste, and the right target depends on workload variability.

Scaling out does not give perfectly linear gains. The **Universal Scalability Law** models relative capacity $C(N)$ with $N$ parallel units:

$$C(N) = \frac{N}{1 + \alpha\,(N - 1) + \beta\,N\,(N - 1)}$$

$\alpha$ represents contention (waiting for shared resources) and $\beta$ represents coherency cost (coordination overhead). Throughput peaks at approximately $N^* = \sqrt{(1 - \alpha)/\beta}$, and adding more units beyond that reduces capacity. The parameters must be fitted from load-test measurements.

```python
from math import ceil

def instances_needed(users, tx_per_user_day, active_hours, peak_factor,
                     service_s, per_instance_concurrency, target_util, min_instances=2):
    avg_rps = users * tx_per_user_day / (active_hours * 3600)
    peak_rps = avg_rps * peak_factor
    concurrent = peak_rps * service_s                      # Little's Law: L = lambda * W
    n = ceil(concurrent / (per_instance_concurrency * target_util))
    return peak_rps, concurrent, max(n, min_instances)     # floor of 2 for redundancy

for users in (40, 600, 3000):
    peak, conc, n = instances_needed(users, 40 if users == 3000 else 40,
                                     8, 5, 1.2, 4, 0.6)
    print(f"users={users}: peak_rps={peak:.2f}, concurrent={conc:.2f}, instances={n}")

def usl(n, alpha, beta):
    return n / (1 + alpha * (n - 1) + beta * n * (n - 1))

ALPHA, BETA = 0.05, 0.0005   # illustrative; fit from load-test data
print(f"Peak at N* = {((1 - ALPHA) / BETA) ** 0.5:.1f}")
for n in (1, 8, 16, 32, 64, 128):
    print(f"N={n}: relative capacity = {usl(n, ALPHA, BETA):.2f}")
```

**Output** (rounded; behavior depends on the inputs and a real system should be validated by load testing)

```text
users=40: peak_rps=0.28, concurrent=0.33, instances=2
users=600: peak_rps=4.17, concurrent=5.00, instances=3
users=3000: peak_rps=20.83, concurrent=25.00, instances=11
Peak at N* = 43.6
N=1: relative capacity = 1.00
N=8: relative capacity = 5.81
N=16: relative capacity = 8.56
N=32: relative capacity = 10.51
N=64: relative capacity = 10.38
N=128: relative capacity = 8.27
```

Two observations follow. The user count grows 75× from 40 to 3,000, but the instance count grows only about 5.5×, because the small deployment is dominated by a redundancy floor and low utilization. At the other extreme, the scalability law shows that doubling units from 64 to 128 can *reduce* capacity if contention and coherency costs are high. Both effects are only visible with measured data, so load and soak tests are mandatory before each wave.

#### Security, Privacy, and Compliance

| Control Area | Production Expectation |
| --- | --- |
| Threat modeling | Documented threats and mitigations for the scaled architecture |
| Security testing | Vulnerability scanning and independent penetration testing, with high-severity findings resolved before go-live |
| Identity and access | Central identity, multi-factor authentication where appropriate, periodic access reviews |
| Data protection | Compliance with the applicable data protection law, including privacy impact assessment where required |
| Records management | Retention, disposal, and audit requirements applied to stored records |
| Supplier assurance | Security and continuity evidence from vendors and hosting providers |
| Incident response | Defined procedures, contacts, and exercised playbooks |

#### Production Readiness Checklist

Severity levels let the review distinguish items that must pass from items that can be tracked as conditions:

| Severity | Meaning | Effect if Failed |
| --- | --- | --- |
| Blocker | Unsafe or unrecoverable to proceed | No-go |
| Major | Significant risk, mitigable with an agreed plan | Conditional go with owner and due date |
| Minor | Low impact | Tracked after go-live |

```python
ITEMS = [
    ("OPS-01", "Runbook approved and on-call rota staffed", "blocker", True),
    ("OPS-02", "Backup restore tested against RPO and RTO", "blocker", False),
    ("SEC-01", "Security review closed", "blocker", True),
    ("SEC-02", "High and critical findings resolved", "blocker", True),
    ("DAT-01", "Migration reconciliation match rate at or above 99.9%", "blocker", True),
    ("FIN-01", "Run budget committed in operating plan", "blocker", True),
    ("PPL-01", "Training completed by at least 80% of wave users", "major", False),
    ("SUS-01", "Energy and cost telemetry live", "major", True),
    ("SUS-02", "Pilot asset decommissioning plan approved", "minor", False),
]

def decide(items):
    failed = {"blocker": [], "major": [], "minor": []}
    for item_id, _desc, severity, passed in items:
        if not passed:
            failed[severity].append(item_id)
    if failed["blocker"]:
        return "NO-GO", failed
    if failed["major"]:
        return "CONDITIONAL-GO", failed
    return "GO", failed

decision, failed = decide(ITEMS)
for sev in ("blocker", "major", "minor"):
    print(f"Failed {sev}: {', '.join(failed[sev]) or 'none'}")
print(f"Decision: {decision}")
```

**Output**

```text
Failed blocker: OPS-02
Failed major: PPL-01
Failed minor: SUS-02
Decision: NO-GO
```

Closing the single blocker (a tested restore) would change the decision to **CONDITIONAL-GO**, with training completion tracked as a condition. Encoding the rule before the review reduces pressure to reinterpret results around a fixed launch date.

---

### Data Migration and Integration

Data is frequently the largest hidden risk in scaling, because pilots use limited or cleaned data while production exposes the full history, duplicates, and inconsistencies.

#### Migration Approach

| Step | Activities |
| --- | --- |
| Profile | Measure completeness, duplicates, format variation, and obsolete records |
| Decide scope | Migrate, archive, or discard, guided by retention rules and value |
| Cleanse and map | Standardize formats, resolve duplicates, map fields to the target model |
| Rehearse | Run full-volume trial migrations in a production-like environment |
| Reconcile | Compare source and target using counts, checksums, and sampled field checks |
| Freeze and delta | Pause changes, migrate the final difference, validate |
| Cut over | Switch users and integrations to the new service |
| Verify | Confirm integrity, access, and performance after cutover |
| Archive and retire | Securely archive or delete source data per policy |

Quantify reconciliation. For each field class, the match rate is:

$$M = \frac{N_{\text{matched}}}{N_{\text{compared}}}$$

Set thresholds in advance (for example, 100% for record counts and a stricter threshold for identifiers than for descriptive fields), and record exceptions with owners. Migrate less data when possible, because every record migrated and stored carries a storage, backup, and energy cost for the life of the service.

#### Integration at Scale

- Use documented, versioned interfaces with explicit contracts, and avoid point-to-point scripts built for the pilot.
- Design for failure: timeouts, retries with back-off, idempotent operations, and queues where appropriate.
- Monitor integration health separately from application health, because many production incidents originate at interfaces.
- Test integrations at projected volumes, including batch jobs and peak periods such as month-end.

---

### Rollout Strategies

| Strategy | Description | Advantages | Risks and Costs | Rollback |
| --- | --- | --- | --- | --- |
| Big bang | Switch everyone at once | Short transition, no dual running | Highest risk and support spike | Hard |
| Phased by group | Waves by department, site, or function | Contained risk, learning between waves | Longer duration, temporary coexistence | Per wave |
| Canary | Route a small share of traffic or users first, then increase | Early detection of defects | Needs routing and monitoring capability | Easy |
| Blue-green | Two production environments, switch traffic between them | Fast switch and rollback | Double infrastructure during switch | Easy |
| Parallel run | Old and new operate together on the same work | Strong comparison and fallback | Double effort, cost, and energy | Easy |
| Strangler fig | Replace legacy functions incrementally behind a facade | Gradual, low-risk migration | Longer, needs a clear routing layer | Per function |
| Shadow mode | New system processes work silently alongside the old one | Tests accuracy and load with no user impact | Does not test user behavior | N/A |

Choose by risk and reversibility. Services with limited tolerance for failure suit canary or blue-green approaches, and organization-wide process changes suit phased waves with strong change support. A parallel run should be **time-boxed**, because indefinite dual running doubles cost, effort, and footprint.

#### Wave Design

Sequence waves to learn quickly while limiting the blast radius:

1. Start with a wave that is typical, not easy, and reasonably sized.
2. Make each wave larger than the last, but not by an unmanageable factor. [Inference] A growth factor of roughly 2-4× between waves is a common heuristic, with support capacity as the binding constraint.
3. Avoid placing the largest or most critical group in the first wave, and avoid launching during seasonal peaks or fiscal close.
4. Give each wave a **hypercare** period (intensified support) and a formal exit review before the next wave starts.
5. Allow time between waves to fix defects found, retrain, and adjust communications.

For percentage-based rollouts (such as canary releases), define the progression and the automated abort conditions in advance:

| Stage | Share of Users or Traffic | Hold Period | Advance If |
| --- | --- | --- | --- |
| 1 | 1-5% | Until a statistically meaningful sample is observed | Error rate and latency within thresholds of the baseline |
| 2 | 10-25% | One or more full business cycles | Support tickets stable, no high-severity incidents |
| 3 | 50% | Short | Capacity headroom maintained |
| 4 | 100% | Hypercare | Wave exit criteria met |

Percentages and hold times are illustrative and should be tuned to the service.

#### Cutover and Rollback

Every cutover should have a documented **rollback plan** and an explicit **point of no return**, after which reversal is impractical (for example, after the legacy data has been decommissioned or has diverged).

```mermaid
flowchart LR
    A["Freeze legacy changes"] --> B["Final data delta migration"]
    B --> C["Reconcile and validate"]
    C --> D{"Go or No-Go at cutover"}
    D -->|No-Go| R["Rollback: reopen legacy and resume"]
    D -->|Go| E["Switch users and integrations"]
    E --> F["Smoke tests and monitoring check"]
    F --> G{"Healthy?"}
    G -->|No| R
    G -->|Yes| H["Hypercare period"]
    H --> I{"Point of no return reached?"}
    I -->|Not yet| H
    I -->|Yes| J["Retire legacy and archive data"]
```

| Cutover Element | Requirement |
| --- | --- |
| Go/no-go criteria | Written, measurable, agreed in advance |
| Rollback trigger | Specific thresholds (for example, severity-1 incident or reconciliation failure) |
| Rollback time budget | Shorter than the maximum tolerable disruption |
| Communication plan | Who is told what and when, including users and stakeholders |
| Decision rights | Named authority for go, hold, and rollback decisions |
| Rehearsal | At least one full dress rehearsal including rollback |

---

### Organizational Scale: Adoption, Training, Support, and Ownership

#### Change Management and Adoption

Technology does not produce benefits unless behavior changes. At scale, the people who were not involved in the pilot encounter the change for the first time.

| Activity | Purpose |
| --- | --- |
| Stakeholder and impact analysis per group | Identify who is affected and how |
| Leadership sponsorship and visible use | Signal commitment |
| Champion network | Local peer support and feedback |
| Role-based training | Teach the tasks each role performs, not just the tool |
| Communications | Explain why, what changes, when, and where to get help |
| Process and policy updates | Align procedures, forms, and rules with the new way of working |
| Formal retirement of the old process | Remove the option to continue the legacy route |
| Feedback loops | Collect and act on issues quickly |

Where the old method remains available, many users continue to use it. Adoption targets therefore usually need a decision to retire the legacy path, with exceptions managed explicitly.

#### Training at Scale

A **train-the-trainer** model uses pilot users and champions to deliver or support training. A simple planning formula for the number of sessions is:

$$S = \left\lceil \frac{N}{c} \right\rceil$$

where $N$ is the number of users to train and $c$ is the class size. For example, 600 users in classes of 20 requires 30 sessions, before allowing for repeat sessions, shifts, and absence. Supplement live sessions with short guides, recordings, and in-application help, and track completion as a readiness criterion for each wave.

#### Support Model

| Tier | Role | Typical Examples |
| --- | --- | --- |
| Tier 0 | Self-service | Knowledge base, guides, in-application help |
| Tier 1 | Service desk | Access, how-to, basic troubleshooting |
| Tier 2 | Application support | Configuration, data fixes, workflow issues |
| Tier 3 | Engineering or vendor | Defects, performance, infrastructure |

Estimate support staffing from expected ticket volume:

$$FTE_{\text{support}} = \frac{U \cdot r \cdot h}{H}$$

$U$ is the number of users, $r$ is tickets per user per month, $h$ is average handling hours per ticket, and $H$ is productive hours per person per month. For example, 600 users at 0.3 tickets per month and 0.75 hours per ticket gives 135 hours, or about 1.1 full-time equivalents at 120 productive hours per month. Ticket rates are typically much higher during hypercare, so plan a temporary surge and track the trend. [Unverified] Appropriate ticket rates and handling times vary widely by service type and should come from pilot data and service-desk history.

#### Hypercare and Handover

**Hypercare** is a defined period of intensified support after go-live. [Unverified] Durations vary, with a few weeks per wave being common. Exit hypercare against measurable criteria:

- Incident volume and severity at or below the agreed threshold for a sustained period.
- Ticket volume trending down toward the planned steady state.
- Known defects triaged, with owners and dates.
- Support staff able to resolve issues without the project team.
- Documentation, runbooks, and training materials complete and owned.

Transition accountability explicitly from the **project** to the **business service owner**. This should be a recorded acceptance, not an assumption.

| Activity | Sponsor | Service Owner | Project Manager | Support Lead | Finance | Sustainability Lead |
| --- | --- | --- | --- | --- | --- | --- |
| Approve go/no-go | A | R | R | C | C | C |
| Operate service and SLOs | I | A/R | C | R | I | C |
| Run budget and renewals | C | A | I | I | R | I |
| Drive adoption in business units | A | R | C | C | I | I |
| Track benefits | A | R | C | I | C | C |
| Decommission legacy | A | R | R | C | C | R |
| Report footprint | I | C | I | I | I | A/R |

---

### Economics at Scale

Costs at production scale combine fixed, step, and variable components:

$$C(n) = C_{\text{fixed}} + c_{\text{marginal}} \cdot n + C_{\text{step}} \cdot \left\lceil \frac{n}{s} \right\rceil$$

$C_{\text{fixed}}$ covers platform, service ownership, and tooling. $c_{\text{marginal}}$ is the per-user cost (licenses, storage). $C_{\text{step}}$ is a cost that rises in steps (for example, an additional support person for every $s$ users).

Benefits only accrue from adopting users, so cost and benefit depend on different populations: costs on *licensed or eligible* users, and benefits on *adopting* users.

```python
from math import ceil

ELIGIBLE = 600
FIXED = 180.0                 # platform, service owner, tooling (per year)
MARGINAL = 0.15               # per licensed user per year
SUPPORT_FTE_COST = 50.0       # per support person per year
USERS_PER_SUPPORT_FTE = 400
BENEFIT_PER_ADOPTER = 1.0     # per adopting user per year, after realization discount

cost = FIXED + MARGINAL * ELIGIBLE + SUPPORT_FTE_COST * ceil(ELIGIBLE / USERS_PER_SUPPORT_FTE)
print(f"Annual run cost: {cost:.1f}")
for a in (0.4, 0.5, 0.6, 0.7, 0.8, 0.9):
    benefit = BENEFIT_PER_ADOPTER * ELIGIBLE * a
    print(f"adoption {a:.0%}: benefit {benefit:.1f}, net {benefit - cost:+.1f}")
print(f"Break-even adoption: {cost / (BENEFIT_PER_ADOPTER * ELIGIBLE):.1%}")
```

**Output** (amounts in thousands of currency units per year)

```text
Annual run cost: 370.0
adoption 40%: benefit 240.0, net -130.0
adoption 50%: benefit 300.0, net -70.0
adoption 60%: benefit 360.0, net -10.0
adoption 70%: benefit 420.0, net +50.0
adoption 80%: benefit 480.0, net +110.0
adoption 90%: benefit 540.0, net +170.0
Break-even adoption: 61.7%
```

The example assumes a pilot measured about 1.2 per adopter-year and an effectiveness factor $\phi$ of roughly 0.83, giving about 1.0. The key finding is the **break-even adoption of about 61.7%**. With the logistic adoption curve from the business case section ($K = 0.85$, $k = 0.5$ per week, $t_0 = 8$ weeks), adoption crosses 61.7% at roughly week 10, so the investment is only recovering its run cost after that point. Adoption plateaus well below break-even would make the service a net cost, which is why adoption is a gate criterion and not a communications afterthought.

| Cost Item to Check | Why It Surprises Teams at Scale |
| --- | --- |
| Licensing tier changes | Volume thresholds move cost non-linearly |
| Support and training | Step costs, and temporary surges during hypercare |
| Data storage growth | Records accumulate for years, along with backups |
| Integration maintenance | Interfaces change as connected systems evolve |
| Cloud consumption | Variable cost grows with usage, so monitor and cap |
| Skills and retention | Specialized skills are costly to replace |
| Upgrades and lifecycle | Regular version and security updates are unavoidable |
| Decommissioning | Legacy retirement and secure disposal have real cost |

**Cost per unit of output** (for example, per transaction or per processed document) is a useful steady-state KPI. It should fall as volume rises, and if it does not, the architecture or operating model is not scaling efficiently.

---

### Sustainability at Scale

Footprint grows with scale, but so do the opportunities to reduce it. Most of the environmental outcome is decided in this phase.

#### Measuring Footprint

The **Software Carbon Intensity (SCI)** specification from the Green Software Foundation expresses carbon per functional unit:

$$SCI = \frac{(E \times I) + M}{R}$$

$E$ is energy consumed (kWh), $I$ is grid carbon intensity (gCO2e per kWh), $M$ is embodied emissions apportioned to the workload, and $R$ is the functional unit (for example, per transaction or per user). Where facility overhead matters, total energy is IT energy multiplied by the power usage effectiveness (PUE) of the facility.

Track energy and carbon per functional unit from the first wave, so the footprint trend is visible as the rollout expands.

#### Efficiency Through Utilization

Servers draw substantial power even when idle, so low-utilization deployments are inefficient per unit of work. Under a simple linear power model:

$$P(u) = P_{\text{idle}} + (P_{\text{max}} - P_{\text{idle}})\,u$$

With $P_{\text{idle}} = 100$ W and $P_{\text{max}} = 250$ W, power per unit of utilization is:

| Utilization $u$ | Power $P(u)$ | Power per Unit of Utilization |
| --- | --- | --- |
| 0.1 | 115 W | 1,150 W |
| 0.6 | 190 W | 317 W |
| 0.8 | 220 W | 275 W |

Consolidating workloads onto fewer, better-utilized machines can therefore reduce energy per unit of work by a large factor. [Inference] The linear power model is a simplification, and actual servers and cloud services behave differently. Latency limits also constrain how high utilization can go, as the capacity planning section shows.

#### Sustainability Practices When Scaling

| Practice | Description |
| --- | --- |
| Right-size continuously | Match capacity to measured load, and review after each wave |
| Autoscale and schedule | Scale down outside business hours where the workload permits |
| Share infrastructure | Use existing shared platforms instead of new dedicated hardware |
| Limit parallel running | Time-box dual operation and shut down the loser promptly |
| Retire legacy | Decommission old systems, licenses, and storage as an explicit deliverable |
| Retire pilot assets | Reuse or recycle pilot-only hardware, delete pilot data, and close accounts |
| Manage embodied carbon | Avoid early hardware replacement and favor reuse and longer lifecycles |
| Plan e-waste | Use compliant reuse, refurbishment, and recycling channels |
| Control data growth | Apply retention and archival rules to limit stored volume |
| Carbon-aware scheduling | Run heavy batch jobs or migrations in lower-carbon periods where grid data exist |
| Account for rebound | If an easier service raises usage, include the added footprint in net results |
| Avoid lock-in | Preserve data portability and open interfaces so future migrations remain possible |

**Net footprint of a migration** should include the one-off footprint of building, migrating, and running both systems for the overlap period, set against the steady-state savings:

$$\Delta E_{\text{net}}(T) = E_{\text{migration}} + P_{\text{legacy}}\,T_{\text{overlap}} + P_{\text{new}}\,T - P_{\text{legacy}}\,T$$

The payback time of the migration's footprint is the horizon $T$ at which $\Delta E_{\text{net}}(T)$ becomes negative. A long overlap period, which increases $P_{\text{legacy}}\,T_{\text{overlap}}$, pushes that payback further out, which is a quantitative reason to time-box parallel runs and decommission promptly. [Unverified] The values depend on the specific systems and must be measured.

---

### Governance, Funding, and Procurement

#### Decision Gates

| Gate | Decision | Evidence |
| --- | --- | --- |
| Scale decision | Commit to production scale-up | Pilot results against criteria, updated business case, readiness plan |
| Production readiness review | Authorize first production wave | Completed checklist with evidence and signed risks |
| Wave exit review | Authorize next wave | Adoption, incidents, support load, cost, footprint |
| Cutover go/no-go | Authorize switch of users and integrations | Reconciliation, rehearsal, rollback plan |
| Hypercare exit | Authorize handover to business as usual | Stable operations, trained support, documentation |
| Decommission confirmation | Confirm legacy and pilot retirement | Disposal and closure evidence |
| Post-implementation review | Judge outcomes against plan | Measured benefits, lessons learned |

Treat the business case as a **living document**. If forecast adoption or benefits fall below the break-even threshold, present the sponsor with options: re-scope, strengthen adoption measures, slow the rollout, or stop.

#### Funding and Contracts

- Move from project funding to an **operating budget** before the first production wave. A service with no run funding fails after handover.
- Confirm license and contract terms for the full scale, including volume tiers, service levels, support hours, price escalation, and exit and data-return clauses.
- In the public sector, check whether a pilot supplier can be contracted for production without a new procurement, and whether the pilot gave that supplier an advantage. [Unverified] Rules vary by jurisdiction, so confirm with procurement and legal advisers.
- Align wave dates with budget cycles, fiscal closes, and peak operational periods.

#### Post-Implementation Review

Schedule reviews after stabilization, for example at 3, 6, and 12 months, and annually thereafter. [Inference] The best intervals depend on how quickly the benefits materialize. Each review should compare measured benefits, costs, adoption, reliability, and footprint with the scale-decision forecast, update the benefits register, and record lessons for the next scaling effort.

---

### Machine-Readable Scale Plan

Recording the scale plan as structured data allows automated validation and consistent reporting.

```yaml
scale_plan:
  id: SCALE-007
  service: digital-document-routing
  source_pilot: PIL-007
  scale_decision:
    date: 2027-06-15
    outcome: scale
    conditions:
      - restore_test_passed
      - run_budget_committed
  service_owner: records-division-head
  slo:
    availability_pct: 99.5
    rpo_hours: 4
    rto_hours: 8
  waves:
    - id: W1
      users: 150
      start: 2027-08-02
      hypercare_weeks: 3
      exit_criteria:
        adoption_min: 0.60
        severity1_incidents_max: 0
        reconciliation_match_min: 0.999
    - id: W2
      users: 400
      start: 2027-09-27
      hypercare_weeks: 3
      exit_criteria:
        adoption_min: 0.70
        support_tickets_per_user_month_max: 0.4
    - id: W3
      users: 600
      start: 2027-11-15
      hypercare_weeks: 4
      exit_criteria:
        adoption_min: 0.75
        benefits_tracking_live: true
  rollback:
    owner: service-owner
    triggers: [severity1_incident, reconciliation_failure, slo_breach_two_periods]
    point_of_no_return: legacy_data_archived
  parallel_run:
    max_weeks: 6
    shutdown_owner: infrastructure-lead
  sustainability:
    metrics: [energy_kwh_per_transaction, paper_reams_per_month, hardware_added_units]
    decommission:
      legacy: [legacy-dms-servers, legacy-licenses]
      pilot: [pilot-sandbox, pilot-test-devices]
      due: 2027-12-31
  financial:
    run_budget_committed: true
    break_even_adoption: 0.617
  post_implementation_reviews: [3m, 6m, 12m]
```

Recommended automated validation rules:

- Every wave has numeric exit criteria and a hypercare duration.
- Wave sizes are non-decreasing, and total users equals the eligible population.
- A rollback owner, triggers, and point of no return are defined.
- Parallel run has a maximum duration and a named shutdown owner.
- Legacy and pilot assets each appear in a decommission list with a due date.
- The forecast adoption plateau exceeds the break-even adoption.
- Run budget is marked committed before the first wave start date.

---

### Common Failure Modes

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| Pilot success treated as readiness | Go-live with unresolved reliability or security gaps | Independent production readiness review with blockers |
| Linear extrapolation | Benefits overstated, costs understated | Apply adoption curves, effectiveness factor, and step costs |
| Hidden pilot support | Production support is understaffed | Record pilot support effort and size the real support model |
| Big-bang cutover | Support spike, outages, difficult rollback | Phased waves, canaries, rehearsed rollback |
| Data surprises | Migration defects, rework, trust loss | Profiling, trial migrations, reconciliation thresholds |
| No legacy retirement | Dual running, double cost and energy | Time-boxed parallel run, explicit decommission deliverable |
| Weak ownership | Service decays after project closure | Named service owner, signed handover, operating budget |
| Optional adoption | Users continue the old process | Retire the legacy route, set and track adoption targets |
| Capacity guesses | Slowdowns or wasted infrastructure | Load testing, headroom targets, continuous right-sizing |
| Single-point integration | Cascading failures | Resilient, monitored, versioned interfaces |
| Vendor surprises | Unexpected cost or lock-in at scale | Contract review for volume pricing, exit, and data return |
| Sustainability ignored | Footprint unmeasured until after rollout | Telemetry from the first wave, decommission plan, SCI tracking |
| Fixed launch date | Blockers waived under pressure | Pre-agreed decision rules, conditional go with owners |
| Pilot purgatory | Many pilots, few services | Funding path and ownership established before the pilot ends |

---

**Key Points**

- Scale decisions should be based on pilot evidence, but benefits and costs must be re-modeled for scale using adoption curves, an effectiveness factor, and fixed, step, and variable costs.
- Production readiness requires hardening (redundancy, security, observability, automation), measurable service objectives, tested recovery, and capacity validated by load testing.
- Roll out in controlled waves with explicit exit criteria, hypercare, tested rollback, and a clearly identified point of no return.
- Data migration needs profiling, rehearsal, and quantified reconciliation, while integrations need resilient, monitored interfaces.
- Adoption, training, support design, and a signed handover to a business service owner determine whether benefits are realized and sustained.
- Break-even adoption is a key control metric, because a scaled service whose adoption plateau falls below break-even is a net cost.
- Sustainability outcomes depend on utilization, right-sizing, time-boxed parallel running, and prompt decommissioning of legacy and pilot assets, with footprint measured from the first wave.

**Conclusion**

Scaling from pilot to production turns validated evidence into a reliable, funded, and owned service. It requires technical hardening, rigorous readiness review, disciplined rollout, organizational change, realistic economics, and measured sustainability, all governed through explicit gates. Programs that treat scaling as a distinct, planned effort (with break-even analysis, rollback paths, hypercare, and decommissioning built in) are more likely to realize benefits, avoid duplicated cost and energy use, and raise digital maturity durably. The behavior of any specific system at scale depends on its architecture, workload, and organization, so each assumption should be verified with measurements at every wave.

**Related Topics**

- Production readiness reviews and operational readiness frameworks
- Site reliability concepts: SLOs, error budgets, and incident management
- Capacity planning, queueing theory, and load testing methods
- Data migration, reconciliation, and data quality management
- Release strategies: canary, blue-green, and strangler fig migration
- Organizational change management and adoption measurement
- Service management and support model design
- Benefits realization management and post-implementation review
- Total cost of ownership and FinOps practices
- Software Carbon Intensity, GreenOps, and GHG Protocol accounting
- Legacy decommissioning, e-waste management, and records disposal
- Procurement, contract design, and vendor exit strategies