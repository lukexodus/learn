## Site Reliability Engineering and Observability


### Definition and Purpose

**Site Reliability Engineering (SRE)** is an engineering discipline, originating at Google, that applies software engineering principles to infrastructure and operations problems. Its central idea is to treat reliability as a **feature with an explicit, measurable target** and to manage the trade-off between reliability and the speed of change using data instead of opinion. **Observability** is the property of a system that allows its internal state to be inferred from the data it emits (metrics, logs, traces, and related signals), so that teams can ask new questions about behavior in production without shipping new code to answer them.

The two are tightly linked. SRE defines **what reliability means** (indicators, objectives, error budgets), and observability provides the **evidence** that tells teams whether those objectives are being met and **why** they are not.

| Term | Core idea | Example |
| --- | --- | --- |
| SRE | Engineering approach to operating reliable services | A team that automates recovery and manages error budgets |
| Reliability | Probability that a service performs its intended function for users when needed | Requests succeed quickly and correctly |
| Observability | Ability to understand internal behavior from external outputs | Tracing one slow request across five services |
| Monitoring | Collecting and alerting on predefined signals | An alert when error rate exceeds a threshold |
| SLI | Service level indicator: a measured aspect of service quality | Proportion of requests completing successfully in under 300 ms |
| SLO | Service level objective: a target for an SLI over a window | 99.9% of requests succeed over 30 days |
| SLA | Service level agreement: an external commitment, often with consequences | A contractual uptime guarantee with service credits |
| Error budget | The permitted amount of unreliability implied by the SLO | 43.2 minutes of allowed failure per 30 days at 99.9% |
| Toil | Manual, repetitive, automatable operational work that scales with service growth | Manually restarting a service every week |
| Incident | An event that degrades or threatens service | A database failover that causes elevated errors |
| Postmortem | A blameless written analysis of an incident | A document with timeline, causes, and follow-up actions |

**Key Points**

- Reliability is a **user-centered** property. The right question is whether users are getting the service they need, not whether every server is healthy.
- **100% reliability is the wrong target** for most services. It is extremely costly, is usually beyond what users can perceive, and leaves no room for change. An explicit SLO below 100% creates a rational budget for risk.
- Monitoring answers **known questions** ("is the error rate high?"). Observability supports **unknown questions** ("why is this one cohort of users seeing slow responses?").
- SRE and DevOps are complementary. SRE is often described as one concrete way to implement DevOps goals with specific practices and metrics. Organizations define the relationship differently, so confirm local usage.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How SRE and observability affect it |
| --- | --- |
| Digital maturity | Measured, data-driven reliability is a defining capability of mature digital services, and it turns uptime from an aspiration into a managed outcome. |
| Modernization sequencing | Observability and SLOs should exist **before** large migrations, so a baseline exists against which to prove that a modernized service is no worse than the legacy one. |
| Risk-balanced delivery | Error budgets let teams release faster when reliability is healthy and slow down when it is not, replacing disputes between "ship" and "stabilize" with a shared metric. |
| Citizen and customer trust | Public-facing digital services, such as portals for permits, payments, and records, depend on predictable availability and fast recovery. |
| Cost | Reliability has diminishing returns, so each additional "nine" costs disproportionately more. SLOs prevent over-investment as well as under-investment. |
| Operational efficiency | Automating toil and improving diagnosis reduces manual effort and incident duration. |
| Compliance and audit | Incident records, change correlation, and retained logs produce evidence for audits. |
| Sustainability | Telemetry and redundancy consume compute, storage, and energy. Right-sized observability, sensible retention, and avoiding unnecessary redundancy reduce waste. [Inference] Net effect depends on data volume, retention, and infrastructure efficiency. |

### Core SRE Principles

| Principle | Meaning |
| --- | --- |
| **Embrace risk** | Choose an appropriate level of reliability instead of maximizing it |
| **Service level objectives** | Define reliability targets in terms users experience |
| **Eliminate toil** | Automate repetitive operational work and cap its share of team time |
| **Monitor with purpose** | Alert on symptoms that need human action, not on every internal fluctuation |
| **Automate** | Prefer software-driven operations over manual procedures |
| **Release engineering** | Make releases safe, repeatable, and reversible |
| **Simplicity** | Reduce complexity, because complex systems fail in complex ways |
| **Blameless culture** | Treat incidents as learning opportunities about systems, not as personal failures |
| **Share ownership** | Developers and operators share responsibility for production behavior |

A commonly cited guideline is to cap toil at a fraction of an SRE team's time (Google's SRE literature suggests keeping it below about 50%), reserving the remainder for engineering work that improves the system. The right ceiling varies by organization.

### Service Level Indicators, Objectives, and Agreements

#### The Relationship

An **SLI** is what you measure, an **SLO** is the target for it, and an **SLA** is the contractual promise (usually looser than the internal SLO, so there is a safety margin).

| Level | Audience | Consequence of missing |
| --- | --- | --- |
| SLI | Engineers | Informational signal |
| SLO | Product and engineering | Triggers reliability work and release decisions |
| SLA | Customers or partners | Contractual remedies such as credits or penalties |

#### Choosing SLIs

A useful SLI is expressed as the **proportion of good events to valid events**:

$$\text{SLI} = \frac{\text{good events}}{\text{valid events}} \times 100\%$$

| Service type | Typical SLIs |
| --- | --- |
| Request-driven (APIs, web) | Availability (successful responses), latency (fast enough responses), correctness |
| Data pipeline | Freshness (data updated within a threshold), completeness, throughput |
| Storage | Durability, availability, latency |
| Batch jobs | Success rate, completion within the expected window |
| User journey | End-to-end success of a critical task (for example, submitting an application) |

**SLI selection guidance**

1. Start from **critical user journeys** and pick a small number of indicators for each.
2. Measure as **close to the user** as practical (load balancer, client-side, or synthetic probes), because server-side metrics can miss failures such as unreachable endpoints.
3. Prefer **percentiles** (for example, the 95th or 99th) over averages for latency, since averages hide the slow tail.
4. Define **valid events** explicitly, for example excluding health checks and requests rejected for client errors.

#### Setting SLOs

| Guidance | Rationale |
| --- | --- |
| Base targets on user needs and current performance, not aspiration | Unrealistic targets cause constant breach |
| Start with a looser SLO and tighten with evidence | Easier to tighten than to relax |
| Use a rolling window (commonly 28 or 30 days) | Smooths noise and aligns with operational cadence |
| Keep the number of SLOs small | Too many dilute focus |
| Make SLOs visible and agreed by product, engineering, and operations | Shared ownership |
| Revisit periodically | Needs and architectures change |

The relationship between SLO targets and allowed downtime shows why each additional "nine" is expensive.

| Availability SLO | Allowed downtime per 30 days (approx.) | Allowed downtime per year (approx.) |
| --- | --- | --- |
| 99% | 7.2 hours | 3.65 days |
| 99.5% | 3.6 hours | 1.83 days |
| 99.9% | 43.2 minutes | 8.76 hours |
| 99.95% | 21.6 minutes | 4.38 hours |
| 99.99% | 4.32 minutes | 52.6 minutes |
| 99.999% | 26 seconds | 5.26 minutes |

### Error Budgets

The **error budget** is the complement of the SLO. It quantifies how much unreliability is acceptable over the window.

$$B = (1 - \text{SLO}) \times N_{\text{valid}}$$

where $N_{\text{valid}}$ is the number of valid events (or total time) in the window. For time-based availability over a window of $T$ minutes:

$$B_{\text{time}} = (1 - \text{SLO}) \times T$$

**Example**

For a 99.9% availability SLO over a 30-day window, $T = 30 \times 24 \times 60 = 43{,}200$ minutes:

$$B_{\text{time}} = (1 - 0.999) \times 43{,}200 = 43.2 \text{ minutes}$$

For a request-based SLO of 99.9% with 20,000,000 valid requests in the window, the budget is $0.001 \times 20{,}000{,}000 = 20{,}000$ failed requests.

#### Error Budget Policy

An **error budget policy** states in advance what happens as the budget is consumed. It converts the budget into decisions.

| Budget status | Typical action |
| --- | --- |
| Healthy (plenty remaining) | Normal feature release pace; room for experiments and risky changes |
| Depleting quickly | Increase scrutiny of releases; prioritize reliability fixes |
| Exhausted | Pause non-essential releases; focus engineering effort on reliability until the budget recovers |
| Exhausted due to a dependency or external cause | Escalate to the owning team; consider adjusting the SLO if the target is unachievable |

**Key Points**

- The policy must be **agreed in advance** by product and engineering leadership. Otherwise it is ignored when it becomes inconvenient.
- Budgets work best as a **shared incentive**: developers want budget to ship, and operators want stability to preserve it.
- Unused budget is not a prize. A service that is far more reliable than its SLO may be over-invested or too conservative with releases.

### Burn Rate and SLO-Based Alerting

The **burn rate** measures how fast the error budget is being consumed relative to the rate that would exactly exhaust it at the end of the window.

$$\text{Burn rate} = \frac{\text{observed error rate}}{1 - \text{SLO}}$$

A burn rate of 1 consumes the budget exactly over the full window. A burn rate of 10 consumes it in one tenth of the window.

**Example**

For a 99.9% SLO, the allowed error rate is 0.1%. If the observed error rate over the last hour is 1.44%, then:

$$\text{Burn rate} = \frac{0.0144}{0.001} = 14.4$$

At that rate, a 30-day budget would be exhausted in $30 / 14.4 \approx 2.08$ days. A burn rate of 14.4 sustained for one hour consumes about 2% of a 30-day budget, since $14.4 \times \frac{1}{720} \approx 0.02$.

A widely used approach is **multi-window, multi-burn-rate alerting**, which combines a long window (to confirm the problem is significant) with a short window (to confirm it is still happening), at several severity tiers.

| Severity | Burn rate | Long window | Short window | Typical response |
| --- | --- | --- | --- | --- |
| Page (urgent) | About 14.4 | 1 hour | 5 minutes | Immediate human response |
| Page (urgent) | About 6 | 6 hours | 30 minutes | Immediate human response |
| Ticket (non-urgent) | About 1 | 3 days | 6 hours | Handle during working hours |

These example thresholds follow patterns described in published SRE guidance, and appropriate values depend on the SLO, traffic volume, and tolerance for noise, so tune them for each service.

### The Three Pillars of Observability and Beyond

Observability is commonly described through three telemetry signal types, sometimes called the **three pillars**, though modern practice adds more.

| Signal | What it is | Strengths | Limitations |
| --- | --- | --- | --- |
| **Metrics** | Numeric measurements aggregated over time | Cheap to store, good for trends, alerting, and SLOs | Low detail, aggregation hides individual requests |
| **Logs** | Timestamped records of discrete events | Rich context and detail | Voluminous and costly, hard to correlate without structure |
| **Traces** | Records of a request's path across services, composed of spans | Show causality and latency breakdown across services | Sampling is usually needed, instrumentation effort |
| **Events / change markers** | Records of deployments, config changes, and flags | Correlate changes with symptoms | Requires discipline to record |
| **Profiles** | Continuous resource usage by code path | Find CPU and memory hot spots | Overhead and tooling maturity vary |
| **Real user and synthetic monitoring** | Measurements from actual browsers or scripted probes | Capture the user's view | Synthetic coverage is limited to scripted paths |

**Key Points**

- The pillars are a **means**, not the goal. Observability is achieved when engineers can ask new questions and get answers quickly.
- **High-cardinality, high-dimensionality data** (for example, request ID, user cohort, version, region) is what enables ad hoc investigation, but it is costly in metrics systems and is often handled better through traces and wide structured events.
- **Correlation across signals** (shared trace IDs and consistent labels in metrics, logs, and traces) is more valuable than any single signal in isolation.

### Instrumentation

#### Standards

**OpenTelemetry** (an open-source CNCF project) provides vendor-neutral APIs, SDKs, and a collector for generating and exporting metrics, logs, and traces. Using open standards reduces lock-in to a single observability vendor. Signal maturity and language support vary by version, so verify current documentation.

#### Method Frameworks

| Framework | Applies to | Signals |
| --- | --- | --- |
| **Four Golden Signals** | User-facing services | Latency, traffic, errors, saturation |
| **RED method** | Request-driven microservices | Rate, errors, duration |
| **USE method** | Infrastructure resources | Utilization, saturation, errors |

#### Instrumentation Practices

1. **Propagate trace context** across all service boundaries, including HTTP calls and message queues.
2. **Use structured logging** with consistent fields (timestamp, severity, service, version, trace ID, request ID).
3. **Standardize naming and units** for metrics and labels across teams.
4. **Avoid sensitive data** in telemetry. Apply redaction and access controls, since logs and traces are widely accessible and often retained long.
5. **Control cardinality** of metric labels. Unbounded labels such as user IDs create runaway cost in metrics systems.
6. **Instrument business events** (applications submitted, payments completed) as well as technical ones, so reliability connects to outcomes.
7. **Record deployments and configuration changes** as events that overlay dashboards.

#### Example: Structured Log Entry and Trace Context

```json
{
  "timestamp": "2026-10-02T09:15:42.381Z",
  "severity": "ERROR",
  "service": "payment-service",
  "version": "2.7.1",
  "environment": "production",
  "trace_id": "4bf92f3577b34da6a3ce929d0e0e4736",
  "span_id": "00f067aa0ba902b7",
  "request_id": "req-55a1",
  "message": "Upstream timeout calling registry-api",
  "upstream": "registry-api",
  "timeout_ms": 2000,
  "attempt": 2
}
```

The shared `trace_id` allows an engineer to jump from this log line to the full distributed trace and to related logs from other services.

### Observability Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="470" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Observability Pipeline Architecture (svg_diagram)</text>
<rect x="30" y="55" width="740" height="70" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="400" y="80" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Instrumented Sources</text>
<text x="400" y="102" font-size="11" text-anchor="middle" fill="#1a1a1a">Applications | Services | Databases | Infrastructure | Browsers and mobile clients | Synthetic probes</text>
<rect x="30" y="155" width="740" height="60" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="400" y="180" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Collection and Processing Layer</text>
<text x="400" y="200" font-size="11" text-anchor="middle" fill="#1a1a1a">Collectors/agents | Sampling | Redaction | Enrichment | Routing and buffering</text>
<rect x="30" y="245" width="230" height="80" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="145" y="272" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Metrics Store</text>
<text x="145" y="292" font-size="11" text-anchor="middle" fill="#1a1a1a">Time series, SLO calculation</text>
<rect x="285" y="245" width="230" height="80" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="272" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Log Store</text>
<text x="400" y="292" font-size="11" text-anchor="middle" fill="#1a1a1a">Search, retention tiers</text>
<rect x="540" y="245" width="230" height="80" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="655" y="272" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Trace Store</text>
<text x="655" y="292" font-size="11" text-anchor="middle" fill="#1a1a1a">Sampled distributed traces</text>
<rect x="30" y="355" width="740" height="80" rx="8" fill="#e1bee7" stroke="#6a1b9a" stroke-width="2" />
<text x="400" y="380" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Consumption Layer</text>
<text x="400" y="402" font-size="11" text-anchor="middle" fill="#1a1a1a">Dashboards | SLO reports | Alert routing and on-call | Incident tooling | Cost and carbon views</text>
<line x1="400" y1="125" x2="400" y2="153" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="200" y1="215" x2="145" y2="243" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="400" y1="215" x2="400" y2="243" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="600" y1="215" x2="655" y2="243" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="145" y1="325" x2="145" y2="353" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="400" y1="325" x2="400" y2="353" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
<line x1="655" y1="325" x2="655" y2="353" stroke="#37474f" stroke-width="2" marker-end="url(#ob)" />
</svg>

### Alerting Philosophy

Poorly designed alerting is the most common cause of on-call fatigue.

| Principle | Meaning |
| --- | --- |
| **Alert on symptoms, not causes** | Page for user-visible impact (errors, latency, SLO burn). Use cause-level metrics (CPU, queue depth) for dashboards and diagnosis. |
| **Every page must be actionable** | If no human action is needed, it should not page. |
| **Every page must be urgent** | If it can wait until morning, route it to a ticket. |
| **Include context** | Link alerts to a runbook, dashboard, and recent changes. |
| **Reduce noise** | Deduplicate, group, and suppress known maintenance windows. |
| **Review regularly** | Track alert volume, actionability, and false-positive rates, and retire alerts that never lead to action. |

#### Alert Quality Metrics

$$\text{Precision} = \frac{N_{\text{actionable alerts}}}{N_{\text{alerts}}} \times 100\%$$

**Example**

If a team receives 120 pages in a month and 78 required action, the precision is $\frac{78}{120} \times 100\% = 65\%$. The other 35% are noise that erodes trust and increases fatigue. A target is to improve precision over time by tuning thresholds, moving causes to dashboards, and adopting SLO-based alerts.

### Example: SLO and Error Budget Calculator

A script that computes SLO compliance, remaining error budget, and burn rate from request counts. This is a conceptual tool, and real systems compute these continuously in their monitoring platform.

`slo_report.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys

import yaml


def evaluate(service: dict) -> dict:
    slo = service["slo_target"]
    total = service["total_requests"]
    bad = service["failed_requests"]
    window_days = service["window_days"]
    elapsed_days = service["elapsed_days"]

    allowed_bad = (1 - slo) * total
    sli = 1 - (bad / total) if total else 1.0
    budget_remaining = 1 - (bad / allowed_bad) if allowed_bad else 0.0
    fraction_window = elapsed_days / window_days
    fraction_budget_used = bad / allowed_bad if allowed_bad else float("inf")
    burn = fraction_budget_used / fraction_window if fraction_window else 0.0
    return {
        "name": service["name"],
        "sli": sli,
        "slo": slo,
        "allowed_bad": allowed_bad,
        "budget_remaining": budget_remaining,
        "burn": burn,
    }


def main(path: str) -> int:
    with open(path, encoding="utf-8") as f:
        services = yaml.safe_load(f)["services"]
    breached = False
    print(f"{'Service':<16}{'SLI':<10}{'SLO':<10}{'Budget left':<13}{'Burn':<6}Status")
    for s in services:
        r = evaluate(s)
        if r["budget_remaining"] < 0:
            status = "BREACHED"
            breached = True
        elif r["burn"] > 1:
            status = "AT RISK"
        else:
            status = "OK"
        print(
            f"{r['name']:<16}{r['sli']*100:<10.3f}{r['slo']*100:<10.3f}"
            f"{r['budget_remaining']*100:<13.1f}{r['burn']:<6.2f}{status}"
        )
    return 1 if breached else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

`services.yaml`:

```yaml
services:
  - name: records-api
    slo_target: 0.999
    total_requests: 8000000
    failed_requests: 3200
    window_days: 30
    elapsed_days: 15
  - name: payment-service
    slo_target: 0.999
    total_requests: 5000000
    failed_requests: 5600
    window_days: 30
    elapsed_days: 15
  - name: search-api
    slo_target: 0.995
    total_requests: 2000000
    failed_requests: 4000
    window_days: 30
    elapsed_days: 15
```

**Output**

```text
Service         SLI       SLO       Budget left  Burn  Status
records-api     99.960    99.900    60.0         0.80  OK
payment-service 99.888    99.900    -12.0        2.24  BREACHED
search-api      99.800    99.500    60.0         0.80  OK
```

For `records-api`, the allowed bad requests are $0.001 \times 8{,}000{,}000 = 8{,}000$. With 3,200 failures, 40% of the budget is used, leaving 60%. Half the window has elapsed, so the burn is $0.40 / 0.50 = 0.80$. For `payment-service`, the allowed bad requests are 5,000, and 5,600 failures give 112% of the budget used, so the remaining budget is -12% and the burn is $1.12 / 0.50 = 2.24$. The script exits with status 1 if any service has breached its budget, so it can gate a release pipeline in line with the error budget policy.

### Incident Management

#### Lifecycle

```mermaid
flowchart TD
    A[Detect: alert or user report] --> B[Triage and declare severity]
    B --> C[Assign roles: incident commander, communications, operations]
    C --> D[Mitigate: restore service first]
    D --> E{Service restored?}
    E -- No --> F[Escalate and try next mitigation]
    F --> D
    E -- Yes --> G[Resolve and verify]
    G --> H[Blameless postmortem]
    H --> I[Track and complete follow-up actions]
    I --> J[Update SLOs, alerts, runbooks, and automation]
```

#### Roles

| Role | Responsibility |
| --- | --- |
| **Incident commander** | Coordinates the response, makes decisions, and delegates; does not usually perform hands-on fixes |
| **Operations lead** | Directs technical investigation and mitigation |
| **Communications lead** | Provides updates to stakeholders and users |
| **Scribe** | Records the timeline for the postmortem |
| **Subject matter experts** | Provide deep knowledge of affected components |

#### Severity Classification

| Severity | Typical criteria | Typical response |
| --- | --- | --- |
| Sev 1 | Critical user-facing outage or data loss risk | Immediate, all hands, executive communication |
| Sev 2 | Significant degradation of an important service | Urgent response, on-call plus relevant experts |
| Sev 3 | Minor degradation or workaround available | Business-hours response |
| Sev 4 | Cosmetic or low-impact issue | Normal backlog |

Definitions should be documented and calibrated to the organization's services and obligations.

#### Mitigate First, Diagnose Later

The first objective is to **restore service**, not to find the root cause. Common mitigations include rolling back a release, disabling a feature flag, failing over, shifting traffic, or scaling capacity. Root-cause analysis follows after impact stops.

#### Incident Metrics

| Metric | Definition |
| --- | --- |
| **MTTD** (mean time to detect) | Average time from the start of an issue to its detection |
| **MTTA** (mean time to acknowledge) | Average time from alert to human acknowledgment |
| **MTTR** (mean time to restore or recover) | Average time from detection to restoration |
| **Incident frequency** | Number of incidents per period, by severity |
| **Repeat incident rate** | Share of incidents with causes seen before |

$$\text{MTTR} = \frac{\sum_{i=1}^{n} (t^{\text{restore}}_i - t^{\text{detect}}_i)}{n}$$

**Example**

Four incidents were restored in 20, 45, 30, and 85 minutes. Then $\text{MTTR} = \frac{20 + 45 + 30 + 85}{4} = 45$ minutes. The mean is sensitive to outliers (the 85-minute incident), so also track the median (37.5 minutes here) and the distribution. "MTTR" is used for several different intervals (repair, recovery, restore, respond), so define it explicitly.

### Blameless Postmortems

A **postmortem** records what happened and what will change. A blameless approach assumes that people acted reasonably given the information they had, and it looks for weaknesses in systems, processes, and tools.

| Section | Content |
| --- | --- |
| Summary | Brief description, impact, and duration |
| Impact | Users affected, error budget consumed, business effect |
| Timeline | Detection, key decisions, mitigation, and resolution, with timestamps |
| Contributing factors | Technical and organizational conditions that allowed the incident (often more than one) |
| What went well | Detection, response, and practices to keep |
| What went poorly | Gaps in detection, tooling, communication, or knowledge |
| Where we got lucky | Near misses that could have made it worse |
| Action items | Specific, owned, prioritized, and time-bound improvements |
| Lessons learned | Insights to share with other teams |

**Key Points**

- Avoid a single "root cause". Complex incidents usually have **multiple contributing factors**, and a single-cause conclusion tends to stop analysis early.
- Avoid "human error" as a conclusion. Ask what made the error easy to make and hard to catch.
- Action items must be **tracked to completion**. A postmortem with no follow-through is documentation, not improvement.
- Share postmortems broadly within the organization, subject to confidentiality needs.

### Capacity, Resilience, and Release Engineering

| Area | Practice |
| --- | --- |
| **Capacity planning** | Forecast demand, test headroom, and plan for growth and peaks, using load tests and utilization trends |
| **Autoscaling** | Scale on meaningful signals such as request rate or queue depth, with limits to prevent cost runaways |
| **Redundancy** | Remove single points of failure across zones or regions, matched to the SLO |
| **Graceful degradation** | Keep core functions running when dependencies fail, for example by serving cached or reduced results |
| **Load shedding and rate limiting** | Protect the service from overload by rejecting excess traffic early |
| **Timeouts, retries, circuit breakers** | Contain failures, using backoff and jitter to avoid retry storms |
| **Safe releases** | Canary releases, progressive rollouts, feature flags, automated rollback driven by SLO signals |
| **Chaos and game days** | Deliberately inject failures or rehearse scenarios to find weaknesses before real incidents do |
| **Disaster recovery** | Define recovery time and recovery point objectives, and test restoration regularly |
| **Dependency management** | Map dependencies, understand their SLOs, and avoid depending on less reliable services in critical paths |

Availability of a service depends on its dependencies. For components in series with availabilities $A_i$:

$$A_{\text{series}} = \prod_{i=1}^{k} A_i$$

**Example**

A service targeting 99.9% depends in series on three components, each 99.95% available. Then $A = 0.9995^3 \approx 0.9985$, or about 99.85%, so even with the service itself perfectly reliable, dependencies alone prevent it from meeting a 99.9% target. This is why SLOs must be set with dependency reliability in mind, and why redundancy, caching, and graceful degradation matter. Components are rarely fully independent, so treat this as an approximation.

### On-Call and Team Practices

| Practice | Purpose |
| --- | --- |
| **Sustainable rotations** | Enough people to avoid burnout, with fair load distribution and compensation or time off in lieu |
| **Primary and secondary on-call** | Provide backup and escalation |
| **Runbooks and playbooks** | Document diagnosis and recovery steps, kept current and linked from alerts |
| **Handoffs** | Brief and structured transfer of context at shift change |
| **Training and shadowing** | Prepare new responders before they carry the pager |
| **Wheel of Misfortune exercises** | Practice incident scenarios in a safe setting |
| **Page load limits** | Track pages per shift, and treat excess as a signal to fix the system |
| **Toil tracking** | Measure and reduce repetitive operational work |
| **Embedded vs. central SRE models** | SRE can be embedded in product teams, operate as a central team, or act as consultants. Each has trade-offs in knowledge, consistency, and scale |

Not every organization needs a dedicated SRE team. Smaller organizations often apply SRE practices (SLOs, blameless postmortems, runbooks, error budgets) within product teams or a platform team.

### Observability Maturity

| Level | Characteristics |
| --- | --- |
| 1. Reactive | Few signals, manual checks, users report outages |
| 2. Basic monitoring | Infrastructure metrics and threshold alerts, siloed tools |
| 3. Structured | Centralized logs, standard dashboards, defined on-call, basic runbooks |
| 4. Service-oriented | SLIs and SLOs for key services, distributed tracing, change markers, blameless postmortems |
| 5. Proactive | Error budget policies drive decisions, SLO-based alerting, automated mitigation, chaos testing |
| 6. Optimizing | Continuous improvement, observability tied to business outcomes, cost and carbon visibility |

Maturity models vary by source. Use them as conversation aids and not as certification criteria.

### Tooling Landscape

Product names and capabilities change quickly, so verify current documentation before selecting tools.

| Category | Purpose | Examples (by category) |
| --- | --- | --- |
| Instrumentation standards | Vendor-neutral telemetry generation | OpenTelemetry APIs, SDKs, and collectors |
| Metrics systems | Time-series storage and querying | Prometheus-compatible systems, managed metrics services |
| Log platforms | Centralized log search and retention | Open-source and commercial log stacks |
| Tracing backends | Store and query distributed traces | Open-source tracing systems, commercial APM |
| Dashboards and visualization | Visual exploration and sharing | Dashboard tools that query multiple backends |
| Alerting and on-call | Routing, escalation, and scheduling | Alert managers and on-call platforms |
| Incident management | Coordination, timelines, status pages | Incident platforms and status page tools |
| SLO management | SLO definition, burn tracking, reporting | Dedicated SLO tools and platform features |
| Synthetic and real-user monitoring | Probes and client-side measurement | Synthetic monitoring and RUM products |
| Chaos engineering | Controlled failure injection | Chaos experiment frameworks |

### Cost and Data Governance of Telemetry

Telemetry can become one of the larger line items in a technology budget.

| Lever | Description |
| --- | --- |
| **Sampling** | Keep all error and slow traces, and sample a fraction of healthy ones (head-based or tail-based sampling) |
| **Log levels and filtering** | Drop or downgrade noisy debug logs in production |
| **Cardinality control** | Limit unbounded labels in metrics |
| **Retention tiers** | Keep recent data in fast storage, older data in cheaper tiers, and delete data with no value |
| **Aggregation and downsampling** | Store coarse resolution for older metrics |
| **Pre-aggregation at the source** | Compute histograms and counters locally rather than shipping raw events |
| **Access control and redaction** | Restrict who can view telemetry and strip sensitive fields |
| **Data residency and retention policy** | Align retention with legal, privacy, and audit requirements |

Approximate monthly telemetry storage is:

$$V = R \times S \times t_{\text{ret}}$$

where $R$ is the event or record rate, $S$ is the average record size, and $t_{\text{ret}}$ is the retention period. Larger of these terms drive cost proportionally.

**Example**

A service group emits 2,000 log lines per second at an average of 400 bytes, retained for 30 days. Per day this is $2{,}000 \times 400 \times 86{,}400 = 69{,}120{,}000{,}000$ bytes, about 69.1 GB (decimal), and over 30 days about 2.07 TB. Dropping debug logs that make up 60% of volume reduces this to about 0.83 TB. Compression, indexing overhead, and replication alter real stored sizes, so these figures are illustrative.

### Security and Privacy Considerations

- **Telemetry may contain personal or sensitive data.** Prevent secrets, credentials, and personal identifiers from entering logs and traces, using redaction at the source and in the collector.
- **Access control**: restrict observability tools by role, and audit access to production data.
- **Integrity**: protect audit-relevant logs from tampering, and retain them according to policy.
- **Security signals**: feed authentication events, access anomalies, and configuration changes into detection workflows.
- **Resilience of the monitoring system**: the observability stack should not share failure domains with the systems it watches, otherwise outages blind the team exactly when visibility is needed.
- **Regulatory context**: public-sector and other regulated environments often impose retention, residency, and records requirements. Verify the applicable local rules.

### Sustainability Considerations

- **Right-size telemetry.** Collect what supports decisions, and avoid collecting everything "just in case". Sampling, log-level discipline, and cardinality control reduce compute, network, and storage load.
- **Retention discipline.** Set retention to match real audit and investigation needs, and tier or delete the rest.
- **Match redundancy to the SLO.** Higher availability targets require more redundancy, and idle standby capacity consumes energy. Avoid targets stricter than users need.
- **Efficient alerting and automation.** Reducing noisy pages and manual toil also reduces wasted effort, and automation of recovery can shorten incidents.
- **Capacity right-sizing.** Use observability data to find over-provisioned, idle, or unused resources and retire them.
- **Carbon visibility.** Expose per-service resource, cost, and estimated emissions in dashboards so teams can see and reduce waste.
- **Efficient synthetic probing.** Probe at a frequency that supports the SLO and not more often than needed.
- **Rebound risk.** Cheap telemetry can encourage uncontrolled data growth. Budgets and review keep total consumption in check.

Operational emissions for an observability workload can be approximated as:

$$\text{Emissions} = E \times \text{PUE} \times CI$$

where $E$ is IT equipment energy (kWh), $\text{PUE}$ is Power Usage Effectiveness, and $CI$ is grid carbon intensity (kg CO₂e per kWh). Inputs for provider-run infrastructure are often estimated or aggregated, so results are approximate.

**Example**

An observability platform consumes 3,000 kWh per month in a facility with PUE 1.5 and grid intensity of 0.45 kg CO₂e per kWh:

$$\text{Emissions} = 3{,}000 \times 1.5 \times 0.45 = 2{,}025 \text{ kg CO₂e per month}$$

Cutting stored and processed telemetry volume by 40% could reduce energy use, but not necessarily by 40%, since fixed baseline infrastructure does not scale linearly with volume. [Inference] The true saving depends on how the platform scales and on idle capacity.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Targeting 100% reliability | Excessive cost, release freezes, no room for change | Set realistic SLOs below 100% and use error budgets |
| SLOs nobody uses | Targets exist but do not influence decisions | Agree an error budget policy and review SLOs in planning |
| Measuring infrastructure instead of users | Dashboards green while users suffer | Define SLIs from critical user journeys |
| Alerting on causes | Pager noise, fatigue, missed real incidents | Alert on symptoms and SLO burn; use causes for diagnosis |
| Averages for latency | Slow tail hidden | Use percentiles and histograms |
| Unbounded metric cardinality | Runaway cost and slow queries | Control labels; use traces and events for high-cardinality detail |
| Logs without structure or correlation | Slow diagnosis | Structured logs with trace and request IDs |
| Tool sprawl and data silos | Engineers switch between disconnected tools | Standardize on open instrumentation and unified views |
| Sensitive data in telemetry | Privacy and security exposure | Redaction, access control, and review of instrumentation |
| Blame-oriented postmortems | People hide information; recurring incidents | Blameless practice and focus on systemic factors |
| Postmortem actions not completed | Repeat incidents | Track actions with owners and due dates, and review completion |
| Monitoring shares the failure domain | Blind during outages | Isolate or replicate the monitoring stack |
| Toil unmeasured | Teams drown in manual work | Track toil and prioritize automation |
| On-call burnout | Attrition, slow response | Limit page load, share rotations, fix noisy alerts |
| Ignoring dependency reliability | SLO unachievable | Map dependencies and include their reliability in targets |
| Observability bolted on after launch | Blind spots during early incidents | Define SLIs and instrumentation as part of design and release criteria |

### Decision Checklist

1. Critical user journeys are identified, and each has a small set of SLIs measured close to the user.
2. SLOs are agreed with product and engineering, based on user needs and current performance.
3. An error budget policy defines actions when budget is healthy, depleting, or exhausted.
4. Alerting is symptom-based, uses multi-window burn rates for SLOs, and every page is actionable and linked to a runbook.
5. Instrumentation uses open standards, with trace context propagated, structured logs, and consistent naming.
6. Metrics, logs, traces, and change events can be correlated, and deployments appear on dashboards.
7. An incident process exists with defined roles, severities, communication, and a mitigate-first approach.
8. Blameless postmortems are written, shared, and their action items are tracked to completion.
9. On-call is sustainable, with training, runbooks, and measured page load.
10. Capacity, redundancy, graceful degradation, and disaster recovery are matched to SLOs and tested.
11. Telemetry is governed for cost, retention, privacy, and access, and the monitoring stack is independent of what it monitors.
12. Reliability, toil, telemetry cost, and estimated emissions are reviewed on a regular cadence.

**Conclusion**

Site Reliability Engineering and observability turn reliability from an aspiration into a managed, measurable property. SLIs and SLOs define what good service means for users, error budgets convert that definition into a shared decision tool for balancing release speed against stability, and observability supplies the evidence needed to detect, diagnose, and learn from failures. These practices are supported by blameless incident management, toil reduction, safe release engineering, and sustainable on-call. For digital maturity, the goal is an organization that measures reliability from the user's perspective, makes data-driven trade-offs, and improves continuously after every incident, rather than relying on heroics. For sustainability, the priorities are collecting only the telemetry that supports decisions, matching redundancy to genuine reliability needs, and using observability data to find and retire waste, while any environmental benefit should be treated as an estimate until measured.

**Related Topics**

- Service level objectives, error budgets, and burn-rate alerting
- OpenTelemetry and vendor-neutral instrumentation
- Distributed tracing and trace sampling strategies
- The Four Golden Signals, RED, and USE methods
- Incident command systems and blameless postmortems
- Chaos engineering and game days
- Capacity planning and autoscaling
- Disaster recovery, RTO, and RPO
- DevOps, CI/CD, and platform engineering
- Microservices and composable architecture
- Toil reduction and operations automation
- FinOps and telemetry cost management
- Green software engineering and carbon-aware computing