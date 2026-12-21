## Software Delivery Performance Metrics (DevOps Research and Assessment)


### Overview

DevOps Research and Assessment (DORA) is a long-running research program, now part of Google Cloud, that studies which technical, process, and cultural capabilities predict high-performing software delivery. Its findings are published annually in the *Accelerate State of DevOps* report. They were popularized by the book *Accelerate* (Forsgren, Humble, Kim, 2018).

The research identified a small set of **software delivery performance metrics** that statistically cluster with organizational outcomes such as profitability, productivity, and team wellbeing. For digital maturity assessment they are valuable because they are:

- **Outcome-oriented**: they measure the result of the delivery system, not activity such as lines of code or story points.
- **Balanced**: they pair speed with stability, so optimizing one at the other's expense becomes visible.
- **Empirically grounded**: they come from multi-year, multi-industry survey and statistical modeling research.
- **Technology-agnostic**: they apply to any stack, from a monolith to microservices.

**Key Points**

- DORA's current model has five metrics, and the original four-metric set has evolved over time rather than staying fixed. [dora](https://dora.dev/guides/dora-metrics/history/)
- Software delivery performance is a *team- and service-level* property. It is not a measure of individual developers.
- The metrics are diagnostic instruments for continuous improvement. They are not performance targets for ranking people.

### Conceptual Model: Throughput and Instability

The research settled on a duality of throughput and stability around 2015. The current five metrics are deployment frequency, lead time for changes, failed deployment recovery time, change fail rate, and deployment rework rate. Change lead time, deployment frequency, and failed deployment recovery time are the throughput metrics, while change fail rate and deployment rework rate measure instability. [dora.dev +2](https://dora.dev/guides/dora-metrics/history/)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" aria-labelledby="dora-t dora-d">
<title id="dora-t">DORA Software Delivery Performance Model (svg_diagram)</title>
<desc id="dora-d">Three throughput metrics and two instability metrics combine into software delivery performance, which feeds organizational and wellbeing outcomes.</desc>
<rect width="760" height="390" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">DORA Software Delivery Performance Model (svg_diagram)</text>
<rect x="30" y="50" width="340" height="190" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="200" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0c4a6e">Software Delivery Throughput</text>
<rect x="50" y="94" width="300" height="38" rx="5" fill="#ffffff" stroke="#0369a1" />
<text x="200" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Change Lead Time</text>
<rect x="50" y="144" width="300" height="38" rx="5" fill="#ffffff" stroke="#0369a1" />
<text x="200" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Deployment Frequency</text>
<rect x="50" y="194" width="300" height="38" rx="5" fill="#ffffff" stroke="#0369a1" />
<text x="200" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Failed Deployment Recovery Time</text>
<rect x="390" y="50" width="340" height="190" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="560" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#7f1d1d">Software Delivery Instability</text>
<rect x="410" y="94" width="300" height="38" rx="5" fill="#ffffff" stroke="#b91c1c" />
<text x="560" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Change Fail Rate</text>
<rect x="410" y="144" width="300" height="38" rx="5" fill="#ffffff" stroke="#b91c1c" />
<text x="560" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Deployment Rework Rate</text>
<text x="560" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">Lower is better for both</text>
<line x1="200" y1="240" x2="200" y2="278" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="560" y1="240" x2="560" y2="278" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<rect x="30" y="280" width="700" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="380" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3b0764">Software Delivery Performance</text>
<line x1="380" y1="320" x2="380" y2="345" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<rect x="30" y="347" width="700" height="34" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#14532d">Organizational performance, team wellbeing, product outcomes</text>
</svg>

### The Five Metrics

#### 1. Change Lead Time (Lead Time for Changes)

**Definition**: the elapsed time from a code change being committed to that change running successfully in production.

$$LT_{change} = t_{production} - t_{commit}$$

- Report a **distribution** (median and 85th/95th percentile), not just a mean. Lead-time data is right-skewed.
- It reflects the health of the whole path: code review, build, test, approval, and release.
- Common bottlenecks: slow reviews, long-running test suites, manual change approvals, batch-based release trains.

#### 2. Deployment Frequency

**Definition**: how often a team successfully deploys to production.

$$DF = \frac{N_{deployments}}{\Delta t}$$

- It is a proxy for **batch size**. Frequent deploys imply small, low-risk, easily diagnosable changes.
- Count deployments of a given service or application to production, not merges or builds.
- Express it in a unit that fits the context (per day, per week, per month) and report trends.

#### 3. Failed Deployment Recovery Time

**Definition**: how long it takes to recover from a deployment that causes a production failure requiring intervention (rollback, roll-forward, hotfix, or feature-flag disablement).

$$FDRT = t_{restored} - t_{failed\_deployment}$$

- This metric was formerly called *time to restore service* or *MTTR*. The recovery measure was refocused on failed deployments, and the broader reliability concept was kept as a separate operational measure. [dora](https://dora.dev/guides/dora-metrics/history/)
- The 2024 research moved this metric from the stability group into the throughput group, on the reasoning that fast recovery supports delivery flow. [pulse](https://pulse.support/blog/dora-metrics-devops)
- Use the median or a percentile. A few long incidents distort the mean.

#### 4. Change Fail Rate

**Definition**: the percentage of deployments that cause a failure in production requiring remediation.

$$CFR = \frac{N_{failed}}{N_{total}} \times 100\%$$

- A "failure" must be defined explicitly per organization (for example, a rollback, a hotfix, a Sev-1/Sev-2 incident attributed to a change, or a breached service-level objective after a release).
- Trivially low values can result from under-reporting. Pair with incident data to validate.

#### 5. Deployment Rework Rate

**Definition**: the ratio of unplanned deployments that happen because of a production issue, calculated as unplanned deployments divided by total deployments. [cd](https://cd.foundation/blog/2025/10/16/dora-5-metrics/)

$$RR = \frac{N_{unplanned}}{N_{total}} \times 100\%$$

- A high rework rate indicates that a meaningful share of deployment effort is firefighting rather than planned feature delivery. [flagsmith](https://www.flagsmith.com/blog/dora-metrics)
- It differs from change fail rate. Change fail rate counts the deployments that *cause* a failure. Rework rate counts the *follow-up* deployments that respond to failures. One failed deployment may trigger several rework deployments.
- Teams already tracking change fail rate may find rework rate partly overlaps with signals they capture, so the extra instrumentation burden may be small. [cd](https://cd.foundation/blog/2025/10/16/dora-5-metrics/)

**Key Points**

- The two stability-oriented metrics (change fail rate and rework rate) catch teams that raise deployment frequency by shipping untested changes.
- Outliers matter. Look at the lead time tail and the longest recovery events, not only the central tendency.

### Metric Reference Summary

| Metric | Group | Question Answered | Direction | Typical Unit |
| --- | --- | --- | --- | --- |
| Change lead time | Throughput | How fast does a change reach users? | Lower is better | Hours/days |
| Deployment frequency | Throughput | How often do we ship? | Higher is better | Deploys per day/week |
| Failed deployment recovery time | Throughput | How fast do we recover from a bad release? | Lower is better | Minutes/hours |
| Change fail rate | Instability | How often do releases break production? | Lower is better | Percent |
| Deployment rework rate | Instability | How much deployment effort is unplanned incident response? | Lower is better | Percent |

### What Is Not Part of Delivery Performance

Reliability was introduced into the research in 2021 and was sometimes mislabeled as a fifth metric, but it measures operational performance (running software) rather than software delivery performance. Keep these concepts separate in an assessment: [dora](https://dora.dev/guides/dora-metrics/history/)

- **Delivery performance**: the five metrics above.
- **Operational performance (reliability)**: availability, latency, error budgets, and SLO attainment.
- **Outcomes**: organizational performance, product success, and team wellbeing (burnout, job satisfaction).

### Performance Benchmarks

DORA historically grouped teams into performance clusters using survey data. The values below are **approximate figures from the 2024 report as recalled** [Unverified]. Cluster definitions change from year to year, so validate against the current report before using them in a formal assessment.

| Metric | Elite | High | Medium | Low |
| --- | --- | --- | --- | --- |
| Change lead time | < 1 day | 1 day to 1 week | 1 week to 1 month | 1 to 6 months |
| Deployment frequency | On demand | Daily to weekly | Weekly to monthly | Monthly to every 6 months |
| Failed deployment recovery time | < 1 hour | < 1 day | < 1 day | 1 week to 1 month |
| Change fail rate | ~5% | ~20% | ~10% | ~40% |

Two cautions apply:

- Cluster membership is not strictly monotonic. In the 2024 data, the medium cluster showed a lower change fail rate than the high cluster, so a hierarchy of "elite > high > medium > low" does not hold on every metric. Treat tiers as descriptive, not as a ladder.
- [Inference] The 2025 research shifted emphasis from four fixed performance tiers toward multiple team archetypes that also incorporate factors such as friction and burnout. Verify the current framing at dora.dev. DORA's Quick Check tool blends the five metrics into an overall 0–10 score, alongside separate throughput and stability scores and comparisons against benchmarks from the 2025 research program. [dora](https://dora.dev/insights/quickcheck-updates/)

### Measurement Architecture

Accurate DORA measurement depends on a clear **event model** and **consistent definitions**, not on a specific tool.

```mermaid
flowchart LR
    A[Version Control Events<br/>commits, merges, PRs] --> D[Event Ingestion Layer]
    B[CI/CD Events<br/>builds, deployments, rollbacks] --> D
    C[Incident and Ticketing Events<br/>incidents, hotfix tickets] --> D
    D --> E[Normalized Event Store<br/>warehouse or time-series DB]
    E --> F[Metric Calculation<br/>lead time, frequency, CFR, FDRT, rework]
    F --> G[Dashboards and Trend Reports]
    G --> H[Team Retrospectives and Improvement Actions]
    H -.->|changes to practices| A
```

#### Required Data Entities

| Entity | Essential Fields | Used For |
| --- | --- | --- |
| Change | change_id, commit_timestamp, service | Lead time start |
| Deployment | deploy_id, service, environment, deployed_at, status, change_ids | Frequency, lead time end |
| Incident | incident_id, started_at, resolved_at, linked_deploy_id | Fail rate, recovery time |
| Remediation | deploy_id, is_unplanned, remediates_deploy_id | Rework rate |

#### Definition Decisions to Document

1. **What counts as a deployment**: production only, per service, and whether feature-flag releases count.
2. **What counts as a failure**: rollback, hotfix, severity threshold, or SLO breach.
3. **Which commit starts the lead-time clock**: first commit on the branch, or the commit that merges.
4. **How to identify unplanned deployments**: labels, branch naming conventions, or incident linkage.
5. **Unit of analysis**: per service or application, never aggregated blindly across heterogeneous systems.

Behavior and data quality vary by toolchain, so reconcile automated numbers against a manual sample of releases before trusting them.

### Example

The following Python script computes all five metrics from a small event set covering a 14-day window. Each record contains the first commit time, the deployment time, whether the deployment failed, whether it was an unplanned (rework) deployment, and, for failed deployments, the time service was restored.

```python
from datetime import datetime
from statistics import median

FMT = "%Y-%m-%d %H:%M"

def t(s):
    return datetime.strptime(s, FMT) if s else None

# (id, first_commit, deployed, failed, rework, restored)
deployments = [
    (1,  "2026-09-01 09:00", "2026-09-01 15:00", False, False, None),
    (2,  "2026-09-02 09:00", "2026-09-03 09:00", False, False, None),
    (3,  "2026-09-03 12:00", "2026-09-04 12:00", True,  False, "2026-09-04 13:30"),
    (4,  "2026-09-04 12:30", "2026-09-04 13:30", False, True,  None),  # hotfix for #3
    (5,  "2026-09-07 09:00", "2026-09-08 09:00", False, False, None),
    (6,  "2026-09-08 10:00", "2026-09-08 16:00", False, False, None),
    (7,  "2026-09-09 09:00", "2026-09-09 21:00", False, False, None),
    (8,  "2026-09-10 09:00", "2026-09-10 15:00", True,  False, "2026-09-10 19:30"),
    (9,  "2026-09-10 17:00", "2026-09-10 19:30", False, True,  None),  # fix for #8
    (10, "2026-09-11 09:00", "2026-09-11 15:00", False, False, None),
]

WINDOW_DAYS = 14
hours = lambda delta: delta.total_seconds() / 3600

lead_times = [hours(t(d) - t(c)) for _, c, d, *_ in deployments]
recoveries = [hours(t(r) - t(d)) for _, _, d, failed, _, r in deployments if failed]
n = len(deployments)

print(f"change_lead_time_median_h: {median(lead_times):.1f}")
print(f"deployment_frequency_per_week: {n / WINDOW_DAYS * 7:.1f}")
print(f"failed_deployment_recovery_median_h: {median(recoveries):.1f}")
print(f"change_fail_rate_pct: {sum(1 for x in deployments if x[3]) / n * 100:.1f}")
print(f"deployment_rework_rate_pct: {sum(1 for x in deployments if x[4]) / n * 100:.1f}")
```

**Output**

```plaintext
change_lead_time_median_h: 6.0
deployment_frequency_per_week: 5.0
failed_deployment_recovery_median_h: 3.0
change_fail_rate_pct: 20.0
deployment_rework_rate_pct: 20.0
```

**Interpretation**: the team deploys about five times per week with a median lead time of six hours, which looks healthy on throughput. A 20% change fail rate and 20% rework rate show that a fifth of its deployments either broke production or existed only to repair it. The correct improvement focus is test and release safety (progressive delivery, automated rollback), not further speed.

#### SQL Sketch for a Warehouse

```sql
-- Assumes a deployments table with: deploy_id, service, deployed_at,
-- caused_failure (boolean), is_unplanned (boolean)
SELECT
  service,
  DATE_TRUNC('week', deployed_at)                         AS week,
  COUNT(*)                                                AS deployments,
  100.0 * AVG(CASE WHEN caused_failure THEN 1 ELSE 0 END) AS change_fail_rate_pct,
  100.0 * AVG(CASE WHEN is_unplanned  THEN 1 ELSE 0 END)  AS rework_rate_pct
FROM deployments
WHERE environment = 'production'
GROUP BY service, DATE_TRUNC('week', deployed_at)
ORDER BY service, week;
```

Function names and date-truncation syntax vary by SQL dialect.

### Interpreting Metric Combinations

| Pattern | Likely Meaning | Typical Response |
| --- | --- | --- |
| High frequency + high rework rate | Speed is outrunning quality controls | Strengthen automated testing, progressive delivery |
| Low change fail rate + high rework rate | Failures are being under-classified, or minor defects trigger many follow-ups | Audit failure definitions and incident linkage |
| Low lead time + low frequency | Fast pipeline but infrequent releases, often caused by approval or release-train policy | Decouple deploy from release with feature flags |
| High lead time + low change fail rate | Heavy gating is achieving stability at the cost of flow | Shrink batch size, automate approvals |
| Long recovery time + low fail rate | Rare but costly failures, often weak observability or rollback | Invest in rollback automation and monitoring |

### Capabilities That Drive the Metrics

DORA's research links the metrics to measurable capabilities. Improving the capability is the lever. Targeting the metric directly is not.

- **Technical**: trunk-based development, continuous integration, test automation, deployment automation, version control for all production artifacts, loosely coupled architecture, monitoring and observability, shifting security left.
- **Process**: working in small batches, lightweight change approval (peer review rather than external approval boards), streamlined flow of work.
- **Cultural**: generative (high-trust, information-flowing) organizational culture, psychological safety, learning from failure, and sustainable work pace.
- **AI-assisted development**: Research on AI adoption has found that delivery stability can worsen even when perceived productivity improves, with more change failures, more rework, and longer recovery associated with adoption. [Inference] This reinforces the need to keep small batch sizes and strong automated verification as AI-generated code volume grows. [pulse](https://pulse.support/blog/dora-metrics-devops)

### Role in Digital Maturity Assessment

Delivery metrics serve as one quantitative input to a broader digital maturity assessment alongside strategy, culture, architecture, and customer outcomes.

The mapping below is an **illustrative** [Inference] way to place observed metric profiles on a maturity scale. It is not an official DORA model.

| Maturity Level | Typical Delivery Profile |
| --- | --- |
| 1: Ad hoc | Monthly or slower releases, multi-week lead time, no consistent failure tracking |
| 2: Repeatable | Scripted pipelines, weekly releases, failure tracking begins |
| 3: Defined | Automated CI/CD, daily to weekly releases, fail and rework rates measured per service |
| 4: Managed | Metrics reviewed in team cadences, progressive delivery, fast automated rollback |
| 5: Optimizing | On-demand deploys, low fail and rework rates, metrics drive capability investment |

### Sustainability Dimensions

- **Human sustainability**: high rework and slow recovery correlate with on-call load, interrupted planned work, and burnout. Rework rate makes this "unplanned work" cost visible and measurable.
- **Delivery sustainability**: small, frequent changes lower the risk per release, which supports a steady, predictable pace instead of heroic release weekends.
- **Environmental sustainability** [Inference]: every redeploy triggers pipeline runs and infrastructure activity that consume energy. A simple planning model for pipeline-related emissions is

$$C_{pipeline} = N_{runs} \times E_{run} \times I$$

where $N_{runs}$ is the number of pipeline executions, $E_{run}$ is the average energy per run, and $I$ is the carbon intensity of the electricity used. Reducing rework and flaky tests lowers $N_{runs}$, although the exact reduction depends on the toolchain and cloud region.

### Common Pitfalls and Anti-Patterns

1. **Goodhart's Law**: when a metric becomes a target, it ceases to be a good measure. Tying bonuses or rankings to these numbers invites gaming (splitting deploys, reclassifying incidents).
2. **Comparing teams**: a mobile app, a mainframe batch system, and a SaaS API have different constraints. Compare a team against its own trend.
3. **Measuring individuals**: the metrics describe a delivery system, not a person.
4. **Optimizing one metric**: pushing frequency without watching fail and rework rates produces instability.
5. **Aggregating too early**: organization-wide averages hide the services that need help.
6. **Inconsistent definitions**: changing what counts as a "failure" mid-quarter invalidates the trend.
7. **Treating the metrics as the goal**: they are indicators. The goal is value delivered to users sustainably.

### Adapting to Constrained Contexts

- **Regulated or change-controlled environments**: measure from commit to *ready-to-deploy* as a secondary lead-time signal, and track the approval wait separately.
- **Packaged, mobile, or embedded software**: treat each release to an app store or customer channel as a deployment, and note that recovery may require a new release or a remote configuration change.
- **Infrequent releases**: report lead time and fail rate per release, and consider feature flags to separate deployment from release.
- **Multiple environments**: always measure production, as pre-production deploys inflate frequency.

### Implementation Roadmap

1. **Baseline**: run a lightweight assessment (such as DORA's Quick Check survey) and pull a manual sample of recent releases.
2. **Define**: write down definitions for deployment, failure, rework, and lead-time boundaries per service.
3. **Instrument**: connect version control, CI/CD, and incident systems into a normalized event store. Open-source starting points include Google's Four Keys project and Apache DevLake [Unverified: check current maintenance status of each].
4. **Validate**: reconcile automated figures against a manual sample.
5. **Review**: discuss trends in team retrospectives and pair each metric with a capability hypothesis.
6. **Improve**: pick one constraint (for example, long test suites), run an experiment, and re-measure.
7. **Govern**: publish metrics transparently, but use them for learning, not performance management.

**Conclusion**

Software delivery performance metrics give an evidence-based way to evaluate how effectively an organization turns ideas into reliable production change. The five-metric model balances throughput (change lead time, deployment frequency, failed deployment recovery time) against instability (change fail rate, deployment rework rate), so speed gains cannot hide quality losses. Used at the team and service level, with clear definitions and a focus on the underlying capabilities, they are a practical anchor for assessing digital maturity and for sustaining a healthy, predictable pace of delivery.

**Related Topics**

- Operational performance and reliability measurement (SLIs, SLOs, error budgets)
- The SPACE framework and developer experience (DevEx) measurement
- Value stream mapping and flow metrics (flow time, flow efficiency, flow load)
- Trunk-based development and continuous integration practices
- Progressive delivery: feature flags, canary releases, automated rollback
- Westrum organizational culture typology and psychological safety
- DORA AI capabilities and measuring AI-assisted development
- Software Carbon Intensity and green software engineering
- Goodhart's Law and designing metric programs that resist gaming