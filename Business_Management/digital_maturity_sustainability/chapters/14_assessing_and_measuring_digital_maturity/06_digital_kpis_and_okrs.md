## Digital KPIs and OKRs


**Key Performance Indicators (KPIs)** are quantified measures that track the performance of a specific capability, service, process, or system against an expected level over time. **Objectives and Key Results (OKRs)** are a goal-setting framework in which an **Objective** states a qualitative, inspiring direction and a small set of **Key Results** state measurable outcomes that show whether the objective has been achieved. In a **digital maturity assessment (DMA)**, KPIs and OKRs connect the point-in-time maturity score to ongoing management: maturity levels describe *how capable and repeatable* a practice is, KPIs show *how well it performs* continuously, and OKRs set *what the organization will change* in a defined period. In a sustainability context, digital KPIs and OKRs also make footprint, resilience, continuity, and inclusion measurable, so that sustainability is managed as an operating discipline rather than described once in a report.

KPIs and OKRs are complementary, not interchangeable. KPIs monitor the health of what exists ("keep the lights on and keep them efficient"), while OKRs drive change ("move from here to there this quarter"). A mature measurement system uses both, linked to the capability map and the maturity targets.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Metric** | Any quantified measurement (for example, number of outages). Not every metric is a KPI. |
| **KPI** | A metric chosen because it signals progress toward a strategic or operational objective, with a defined target and owner. |
| **Leading indicator** | A measure that signals likely future performance (for example, share of staff trained). |
| **Lagging indicator** | A measure that reports results after the fact (for example, citizen satisfaction score). |
| **Input / output / outcome / impact** | Levels of the results chain: resources used, products delivered, changes achieved, and longer-term effects. |
| **Objective (OKR)** | A qualitative, time-bound statement of what is to be achieved. |
| **Key Result (KR)** | A measurable outcome with a starting value and target value that indicates objective achievement. |
| **Initiative** | A project or activity undertaken to move a key result. Initiatives are not key results. |
| **Baseline** | The measured starting value of an indicator. |
| **Target** | The desired value of an indicator at a stated date. |
| **Threshold / tolerance** | The value at which performance becomes unacceptable and triggers action. |
| **Indicator definition (metric specification)** | The documented formula, data source, unit, frequency, owner, and boundary for a measure. |
| **Committed vs. aspirational OKR** | Committed OKRs are expected to be fully achieved; aspirational OKRs stretch the organization and are expected to be only partly achieved. |
| **Vanity metric** | A measure that looks impressive but does not inform decisions (for example, total page views with no link to service outcomes). |
| **Goodhart's law** | The observation that when a measure becomes a target, it tends to stop being a good measure. |

**Key Points**

- A KPI without a **definition, baseline, target, owner, and data source** is only a number.
- A Key Result measures an **outcome**, not an activity. "Launch the portal" is an initiative; "70% of permit applications submitted online" is a key result.
- Every KPI and OKR should trace to a **capability**, a **maturity dimension**, and a **strategic objective**.

---

### KPIs vs. OKRs

| Aspect | KPIs | OKRs |
| --- | --- | --- |
| **Purpose** | Monitor ongoing performance and health | Drive focused change and improvement |
| **Time horizon** | Continuous, reported at regular intervals | Time-boxed (commonly a quarter or a year) |
| **Nature** | Steady-state measures, often permanent | Changing set, retired when achieved |
| **Target logic** | Meet or stay within a defined level | Stretch or commit to an improvement |
| **Scope** | Broad coverage of operations | Few, prioritized objectives |
| **Typical review** | Dashboards, periodic operational reviews | Check-ins and end-of-cycle reviews |
| **Failure mode** | Metric overload, vanity metrics, gaming | Too many objectives, activity-based key results, sandbagging |
| **Link to maturity** | Evidence for indicators; ongoing verification of levels | Mechanism to close gaps and reach target levels |

A common integration pattern: **KPIs provide the baseline and the health checks; OKRs target the specific KPIs or maturity gaps that need to move.** For example, a KPI "restore test success rate" is monitored continuously, while an OKR sets a key result to raise it from 0% to 100% of critical systems within two quarters.

---

### How KPIs and OKRs Fit the Maturity Assessment

```mermaid
flowchart TD
    S[Strategy and objectives] --> CM[Capability map]
    CM --> MA[Maturity assessment: levels per capability]
    MA --> GAP[Gaps to target maturity]
    GAP --> OKR[OKRs: objectives and key results to close gaps]
    CM --> KPI[KPIs: ongoing performance measures per capability]
    KPI --> EV[Evidence for next assessment]
    OKR --> INI[Initiatives and projects]
    INI --> KPI
    KPI --> REV[Review and adjust]
    OKR --> REV
    REV --> MA
```

| Link | How it works |
| --- | --- |
| **Maturity assessment to OKRs** | The prioritized gaps become candidate objectives; target maturity levels become key result targets. |
| **Maturity assessment to KPIs** | Indicators used in scoring become KPIs, so the same data supports continuous monitoring. |
| **KPIs to next assessment** | KPI history provides system-generated evidence, which is strong evidence under the evidence rules. |
| **OKRs to roadmap** | Key results become measurable milestones on the roadmap. |
| **Capability map to both** | Every KPI and OKR names the capability it concerns and its owner. |

**Key Points**

- Using the same indicator definitions for assessment and KPI tracking avoids the cost and inconsistency of collecting similar data twice.
- Maturity levels move slowly. KPIs and OKRs provide the **faster feedback loop** between assessment cycles.

---

### Designing Good KPIs

#### The Results Chain

KPIs can sit at different points of the chain. Mixing levels without labeling them leads to confused interpretation.

| Level | Meaning | Digital example | Sustainability example |
| --- | --- | --- | --- |
| **Input** | Resources committed | IT budget, staff hours on digital delivery | Budget allocated to hardware refresh and energy metering |
| **Activity / process** | Work carried out | Number of services redesigned | Number of devices audited for lifecycle |
| **Output** | Direct products | Number of services available online | Share of retired devices certified for reuse or recycling |
| **Outcome** | Changes in behavior or capability | Share of applications submitted online; processing time | kWh per transaction |
| **Impact** | Long-term effect | Citizen trust and inclusion in digital services | Reduced operational emissions of digital services |

Outcome and impact KPIs are the most meaningful but are harder to attribute and slower to move. Output and process KPIs are easier to measure but can be gamed. A balanced set includes several levels.

#### Characteristics of a Good KPI

| Criterion | Test |
| --- | --- |
| **Relevant** | Does it tie to a stated objective or capability? |
| **Specific and unambiguous** | Would two analysts compute the same value? |
| **Measurable** | Is data available at acceptable cost? |
| **Actionable** | Can someone change the result by acting? |
| **Timely** | Is it available frequently enough to support decisions? |
| **Comparable** | Can it be compared across units and over time? |
| **Owned** | Is there a named accountable person? |
| **Balanced** | Does it avoid encouraging harmful side effects? |
| **Proportionate** | Is the effort of collection justified by its decision value? |

#### SMART and Related Criteria

| Letter | Meaning | Weak example | Strong example |
| --- | --- | --- | --- |
| **S**pecific | Clear subject and scope | "Better data" | "Share of record series with an approved retention schedule" |
| **M**easurable | Defined formula and scale | "Improve uptime" | "Monthly availability of the permit portal, in percent" |
| **A**chievable | Realistic with resources | "100% perfection" | "At least 99.5% availability" |
| **R**elevant | Linked to a decision | "Count all tickets" | "Median time to resolve priority-one incidents" |
| **T**ime-bound | Has a date | "Eventually" | "By the end of Q4 2026" |

#### Indicator Definition Template (Metric Specification)

Every KPI needs a written definition so that it is computed the same way each time.

| Field | Example |
| --- | --- |
| **ID** | KPI-TI-05 |
| **Name** | Critical system restore test success rate |
| **Capability** | Business Continuity and Recovery |
| **Maturity dimension** | Technology and Infrastructure; Sustainability and Resilience |
| **Objective supported** | Ensure continuity of critical services |
| **Definition** | Share of critical systems with a documented, successful restore test in the last 12 months |
| **Formula** | (Critical systems with successful restore test in last 12 months) / (Total critical systems) × 100 |
| **Unit** | Percent |
| **Data source** | Backup system logs; restore test reports |
| **Frequency** | Quarterly |
| **Owner** | IT Manager |
| **Baseline** | 20% (2026 Q3) |
| **Target** | 100% by 2027 Q2 |
| **Threshold (red)** | Below 50% |
| **Boundary** | Systems listed in the critical systems register |
| **Known limitations** | Depends on completeness of the register |

#### Leading and Lagging Indicators

| Pair | Leading | Lagging |
| --- | --- | --- |
| Data quality | Share of data entry staff trained on standards | Share of records failing validation checks |
| Resilience | Restore tests performed per quarter | Recovery time actually achieved in an incident |
| Service adoption | Share of staff able to support citizens in digital channels | Share of transactions completed online |
| Sustainability | Share of procurements using lifecycle criteria | Hardware average lifespan; e-waste volume |

Leading indicators allow earlier correction but are only valid if the assumed link to results holds. [Inference: the strength of the relationship between a leading and lagging indicator is context-dependent and should be checked with data over time.]

---

### Digital KPI Catalog by Dimension

The following are illustrative KPIs organized by maturity dimension. They are starting points to be adapted, not a mandatory list. Select a small set per dimension aligned to the assessment objectives.

#### Strategy and Governance

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Digital initiatives aligned to strategy | Initiatives mapped to a strategic objective ÷ total initiatives | Process |
| Digital investment decisions with documented benefits case | Decisions with benefits case ÷ total decisions | Process |
| Benefits realization rate | Benefits realized ÷ benefits planned | Outcome |
| Policy review currency | Digital policies reviewed within their cycle ÷ total policies | Process |

#### Citizen and Customer Experience

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Digital service availability | Eligible services available end to end online ÷ total eligible services | Output |
| Digital adoption rate | Transactions completed online ÷ total transactions for the service | Outcome |
| Median end-to-end processing time | Median days from application to decision | Outcome |
| User satisfaction | Mean satisfaction score from post-service survey | Outcome |
| Accessibility conformance | Services passing accessibility tests ÷ services tested | Output |
| Assisted-digital coverage | Service points able to help users complete services online ÷ total service points | Output |

#### Process and Operations

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Process digitization rate | Processes executed digitally end to end ÷ total targeted processes | Output |
| First-time-right rate | Applications completed without rework ÷ total applications | Outcome |
| Manual re-keying incidents | Count of data re-entry events between systems | Process |
| Paper volume | Pages printed or physical files created per period | Outcome |

#### Data and Information Management

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Retention schedule coverage | Record series with approved schedule ÷ total record series | Output |
| Data quality pass rate | Records passing validation rules ÷ records checked | Outcome |
| Share of datasets with named owner and steward | Datasets with assigned roles ÷ total registered datasets | Process |
| Data request fulfillment time | Median days to fulfill an authorized data request | Outcome |
| Privacy incident rate | Confirmed privacy incidents per period | Outcome |

#### Technology and Infrastructure

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Availability of critical systems | Uptime ÷ scheduled operating time | Outcome |
| Share of critical systems on supported software | Systems on vendor-supported versions ÷ critical systems | Output |
| Mean time to restore (MTTR) | Average time to restore service after an incident | Outcome |
| Patch currency | Critical patches applied within target time ÷ critical patches released | Process |
| Restore test success rate | See definition template above | Output |
| Integration reuse | Integrations using shared services ÷ total integrations | Output |

#### People and Culture

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Digital skills coverage | Staff meeting the defined skill profile for their role ÷ total staff in role | Outcome |
| Training completion rate | Staff completing required training ÷ staff assigned | Process |
| Key-person coverage | Critical systems with at least two trained operators ÷ critical systems | Output |
| Change readiness score | Mean score from a change readiness survey | Outcome |

#### Sustainability and Resilience

| KPI | Formula or definition | Type |
| --- | --- | --- |
| Energy intensity of digital operations | kWh of digital infrastructure ÷ functional unit (for example, transactions or staff) | Outcome |
| Carbon intensity of digital services | kgCO₂e ÷ functional unit | Outcome |
| Hardware average age in service | Mean years in service for active devices | Output |
| Device reuse and certified recycling rate | Retired devices reused or certified recycled ÷ retired devices | Output |
| Vendor exit readiness | Critical systems with documented, tested exit plan ÷ critical systems | Output |
| Funding continuity | Critical systems with multi-year maintenance funding ÷ critical systems | Output |
| Recovery objective attainment | Incidents where recovery time met target ÷ total incidents | Outcome |
| Sustainable procurement share | Procurements with lifecycle or footprint criteria ÷ total procurements | Process |

**Footprint KPI caution.** Energy and carbon KPIs are only comparable when the **boundary and method** are stated: which systems are included (on-premises, cloud, end-user devices), which emission categories are covered, and which emission factors are used. For software services, the **Software Carbon Intensity (SCI)** formulation, $\text{SCI} = ((E \times I) + M) \text{ per } R$, provides one way to express carbon intensity per functional unit, where $E$ is energy consumed, $I$ is electricity carbon intensity, $M$ is embodied emissions attributed to the software, and $R$ is the functional unit. [Unverified: confirm the current specification text and permitted boundary rules against the official publication before adopting it.]

---

### Designing Good OKRs

#### Anatomy of an OKR

```mermaid
flowchart TD
    O[Objective: qualitative, inspiring, time-bound]
    O --> KR1[Key Result 1: metric, baseline, target]
    O --> KR2[Key Result 2: metric, baseline, target]
    O --> KR3[Key Result 3: metric, baseline, target]
    KR1 --> I1[Initiatives that move KR1]
    KR2 --> I2[Initiatives that move KR2]
    KR3 --> I3[Initiatives that move KR3]
```

| Component | Rule | Example |
| --- | --- | --- |
| **Objective** | Qualitative, directional, understandable without a number, time-bound by the cycle | "Make our critical records safe and recoverable" |
| **Key Result** | Quantitative, measurable outcome with baseline and target, verifiable | "Raise the restore test success rate for critical systems from 20% to 100%" |
| **Initiative** | A task or project that moves a key result; tracked separately | "Run restore tests on the five remaining critical systems" |

#### Rules of Thumb

- **Few objectives:** commonly 3 to 5 per team per cycle, so that attention is not diluted. [Inference: this is a widely used practitioner guideline, not a fixed rule.]
- **Few key results per objective:** commonly 2 to 5.
- **Outcomes, not activities:** "Complete 12 workshops" is an activity. "Reduce median permit processing time from 14 days to 7" is an outcome.
- **Measurable and verifiable:** someone else should be able to check the value.
- **Ambitious but honest:** aspirational key results are set so that full achievement is uncertain; committed key results are set so that full achievement is expected. Label which is which.
- **Ownership:** each objective has one accountable owner; each key result has one owner.
- **Alignment, not cascade:** OKRs link upward to organizational objectives, but teams contribute their own key results rather than receiving mechanically divided targets.

#### Weak vs. Strong Key Results

| Weak (activity or vague) | Strong (outcome-based) |
| --- | --- |
| "Implement a new records system" | "Increase the share of record series with an approved retention schedule from 29% to 80%" |
| "Improve data quality" | "Raise the data quality pass rate for the master register from 82% to 95%" |
| "Launch the online permit portal" | "Reach 60% of permit applications submitted online, up from 12%" |
| "Reduce energy" | "Reduce kWh per transaction for records systems from 0.33 to 0.25 using metered data" |
| "Train staff" | "Increase staff meeting the digital skills profile for their role from 35% to 70%" |
| "Create an exit plan" | "Document and test exit plans for 100% of critical systems, up from 0 of 8" |

#### Example OKR Set from Maturity Gaps

| Objective | Key Results | Linked maturity gap |
| --- | --- | --- |
| **O1: Make critical records safe and recoverable** | KR1.1: Restore test success rate for critical systems from 20% to 100%. KR1.2: Documented, tested exit plans for critical systems from 0 of 8 to 8 of 8. KR1.3: Mean time to restore for priority-one incidents from 18 hours to 6 hours. | Technology; Sustainability and Resilience |
| **O2: Build trustworthy, well-governed data** | KR2.1: Retention schedule coverage from 29% to 80%. KR2.2: Datasets with named owner and steward from 25% to 90%. KR2.3: Data quality pass rate from 82% to 95%. | Data and Records |
| **O3: Make digital services easy for every citizen** | KR3.1: Share of eligible permit applications submitted online from 12% to 60%. KR3.2: Services passing accessibility testing from 3 of 12 to 9 of 12. KR3.3: Median processing time from 14 days to 7 days. | Citizen Services |
| **O4: Run digital operations with a lighter footprint** | KR4.1: Metering in place for 100% of server rooms. KR4.2: kWh per transaction for records systems from 0.33 to 0.25. KR4.3: Retired devices reused or certified recycled from 40% to 90%. | Sustainability |

*All values are illustrative.*

---

### Scoring, Tracking, and Reviewing

#### Key Result Progress

For a key result with baseline $b$, current value $c$, and target $t$, linear progress is:

$$\text{Progress} = \frac{c - b}{t - b}$$

clipped to the range $[0, 1]$ for reporting. This formula works for both increasing targets ($t > b$) and decreasing targets ($t < b$), because the sign cancels in the ratio.

**Objective score:**

$$\text{Score}_O = \frac{1}{n}\sum_{k=1}^{n} \text{Progress}_k$$

or a weighted version $\sum_k w_k \text{Progress}_k$ with $\sum_k w_k = 1$, when key results differ in importance.

```python
import pandas as pd

krs = pd.DataFrame([
    # id,      objective, baseline, current, target
    ("KR1.1", "O1", 20.0,  60.0, 100.0),   # restore test success rate (%)
    ("KR1.2", "O1",  0.0,   3.0,   8.0),   # exit plans documented and tested
    ("KR1.3", "O1", 18.0,  12.0,   6.0),   # MTTR hours (lower is better)
    ("KR2.1", "O2", 29.0,  55.0,  80.0),   # retention schedule coverage (%)
    ("KR2.2", "O2", 25.0,  60.0,  90.0),   # datasets with owner and steward (%)
    ("KR2.3", "O2", 82.0,  88.0,  95.0),   # data quality pass rate (%)
], columns=["kr", "objective", "baseline", "current", "target"])

krs["progress"] = ((krs["current"] - krs["baseline"]) /
                   (krs["target"] - krs["baseline"])).clip(0, 1)

print(krs[["kr", "objective", "progress"]].round(2).to_string(index=False))
print()
print(krs.groupby("objective")["progress"].mean().round(2).to_string())
```

**Output**

```text
   kr objective  progress
KR1.1        O1      0.50
KR1.2        O1      0.38
KR1.3        O1      0.50
KR2.1        O2      0.51
KR2.2        O2      0.54
KR2.3        O2      0.46

objective
O1    0.46
O2    0.50
```

#### Interpreting Scores

| Score band | Typical reading for aspirational OKRs | Typical reading for committed OKRs |
| --- | --- | --- |
| About 0.0 to 0.3 | Little progress; review priority or approach | Off track; escalate |
| About 0.4 to 0.7 | Good progress on a stretch goal | At risk; corrective action |
| About 0.7 to 1.0 | Strong delivery | On track or achieved |

[Inference: these bands are a widely used convention for aspirational OKRs, not a universal standard. Organizations should define their own bands and apply them consistently.] Linear progress treats every unit of improvement as equal, but improvement is often non-linear (the last 10% is usually harder than the first 10%). Treat the score as a conversation starter and not an exact measure of effort or value.

#### KPI Status (RAG) Logic

Thresholds make KPI status transparent and consistent.

| Status | Rule (example for a "higher is better" KPI) |
| --- | --- |
| **Green** | Value is at or above target |
| **Amber** | Value is below target but above the red threshold |
| **Red** | Value is at or below the red threshold |

```python
def rag(value, target, red, higher_is_better=True):
    if higher_is_better:
        if value >= target: return "Green"
        if value <= red:    return "Red"
        return "Amber"
    else:
        if value <= target: return "Green"
        if value >= red:    return "Red"
        return "Amber"

# Restore test success rate: target 100, red threshold 50
print(rag(60, 100, 50))                         # Amber
# MTTR hours: target 6, red threshold 24 (lower is better)
print(rag(12, 6, 24, higher_is_better=False))   # Amber
print(rag(30, 6, 24, higher_is_better=False))   # Red
```

**Output**

```text
Amber
Amber
Red
```

Thresholds should be set in the metric specification before data are collected, not adjusted after results are known.

#### Review Cadence

| Cadence | Forum | Content |
| --- | --- | --- |
| **Weekly or biweekly** | Team check-in | Key result confidence and blockers |
| **Monthly** | Operational review | KPI dashboard, exceptions, risks |
| **Quarterly** | Leadership review | OKR scoring, retrospective, new cycle setting |
| **Annual** | Strategy and assessment cycle | KPI set review, link to maturity re-assessment, target revision |

A **confidence rating** (for example, a team's own judgment of the likelihood of achieving each key result) updated at each check-in provides early warning before numbers move.

---

### Measuring Progress Statistically

KPI series are noisy. Reacting to every fluctuation wastes effort, while ignoring real shifts delays correction.

#### Distinguishing Signal from Noise

For a KPI series $x_1, \dots, x_n$, a simple control-limit approach uses the mean and standard deviation of a stable baseline period:

$$\text{UCL} = \bar{x} + k\,s \qquad \text{LCL} = \bar{x} - k\,s$$

where $k$ is commonly 2 or 3. Points outside the limits suggest variation beyond routine fluctuation. This approach assumes a reasonably stable and roughly symmetric process, so it should be treated as a screening aid and not a formal proof. [Inference: appropriate limits depend on the data distribution and the cost of false alarms.]

```python
import numpy as np

# Monthly portal availability (%) baseline months, then recent months
baseline = np.array([99.6, 99.4, 99.7, 99.5, 99.6, 99.3, 99.6, 99.5])
recent   = np.array([99.5, 99.2, 98.1, 99.4])

mean, sd = baseline.mean(), baseline.std(ddof=1)
ucl, lcl = mean + 3 * sd, mean - 3 * sd
print(f"Baseline mean={mean:.2f}, sd={sd:.2f}, limits=({lcl:.2f}, {ucl:.2f})")

for i, v in enumerate(recent, start=1):
    flag = "OUTSIDE limits" if (v < lcl or v > ucl) else "within limits"
    print(f"Recent month {i}: {v:.1f}  {flag}")
```

**Output**

```text
Baseline mean=99.53, sd=0.14, limits=(99.11, 99.95)
Recent month 1: 99.5  within limits
Recent month 2: 99.2  within limits
Recent month 3: 98.1  OUTSIDE limits
Recent month 4: 99.4  within limits
```

#### Small-Sample Rates

For KPIs expressed as proportions based on few cases (for example, "3 of 8 critical systems have an exit plan"), a single change shifts the percentage sharply. Report the underlying **counts** next to the percentage, and avoid reading trends from small denominators.

A confidence interval for a proportion $\hat{p}$ from $n$ observations (normal approximation) is:

$$\hat{p} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

The normal approximation performs poorly with small $n$ or proportions near 0 or 1, so use an exact or Wilson interval when precision matters.

---

### Linking KPIs and OKRs to Maturity Levels

KPIs can provide **objective evidence thresholds** for maturity levels, which supports the evidence rules of the assessment.

| Maturity dimension / indicator | Level 2 | Level 3 | Level 4 | Level 5 |
| --- | --- | --- | --- | --- |
| Retention schedule coverage | At least 10% | At least 40% | At least 70% | At least 90% |
| Restore test success (critical systems) | Some systems tested | At least 50% tested within 12 months | At least 90% tested, with results reviewed | 100% tested, with automated verification |
| Vendor exit readiness | Plans for a few systems | Plans documented for most critical systems | Plans tested for critical systems | Tested and reviewed regularly, built into contracts |

The thresholds are illustrative design choices. Fix them before scoring and apply them consistently.

```python
def level_from_kpi(value, cuts):
    """cuts: ascending list of thresholds for levels 2, 3, 4, 5."""
    level = 1
    for c in cuts:
        if value >= c:
            level += 1
    return level

retention_cuts = [10, 40, 70, 90]
for pct in (5, 29, 55, 80, 95):
    print(pct, "->", level_from_kpi(pct, retention_cuts))
```

**Output**

```text
5 -> 1
29 -> 2
55 -> 3
80 -> 4
95 -> 5
```

**Key Points**

- KPI thresholds mapped to levels make scoring auditable and repeatable between cycles.
- OKR targets can be expressed as "move this KPI across the threshold for the next level," which links the key result directly to a maturity target.
- A single KPI rarely justifies a level on its own. Apply the evidence and corroboration rules from the assessment design.

---

### Data, Tooling, and Governance for Measurement

#### Measurement Architecture

```mermaid
flowchart LR
    SRC1[Operational systems: service, ERP, ticketing] --> ING[Data collection and validation]
    SRC2[Infrastructure and monitoring: uptime, backups] --> ING
    SRC3[Facilities and sustainability data: meters, assets] --> ING
    SRC4[Surveys and manual returns] --> ING
    ING --> STORE[Governed indicator store]
    STORE --> CALC[Indicator calculation per specification]
    CALC --> DASH[Dashboards and reports]
    CALC --> OKRT[OKR tracking]
    DASH --> REVIEW[Review forums]
    OKRT --> REVIEW
    REVIEW --> ACTION[Decisions and actions]
```

#### Data Source Principles

| Principle | Explanation |
| --- | --- |
| **Automate where reliable** | System-generated data is more consistent and less open to manipulation than manual returns |
| **Single source of truth** | Each KPI has one authoritative source and calculation |
| **Validate** | Automated range checks, completeness checks, and reconciliation |
| **Document lineage** | Record where each value comes from and how it was transformed |
| **Protect personal data** | Aggregate; avoid collecting personal data not required for the indicator |
| **Minimize burden** | Reuse existing data; do not create parallel collection exercises |
| **Preserve history** | Keep time series and metric version history so trends remain valid |

#### Representing Indicator Definitions as Data

```yaml
kpi:
  id: KPI-TI-05
  name: Critical system restore test success rate
  capability: CAP-SR-01
  dimension: [technology_infrastructure, sustainability_resilience]
  objective: "Ensure continuity of critical services"
  formula: "critical_systems_with_successful_restore_12m / total_critical_systems * 100"
  unit: percent
  frequency: quarterly
  owner: "IT Manager"
  data_source: "backup_system_logs; restore_test_reports"
  baseline: {value: 20, date: "2026-09-30"}
  target:   {value: 100, date: "2027-06-30"}
  thresholds: {red_at_or_below: 50, higher_is_better: true}
  boundary: "systems listed in critical_systems_register v3"
  version: "1.0"

okr:
  id: O1
  objective: "Make critical records safe and recoverable"
  cycle: "2026-Q4"
  type: aspirational
  owner: "IT Manager"
  key_results:
    - id: KR1.1
      kpi_ref: KPI-TI-05
      baseline: 20
      target: 100
      owner: "Infrastructure Lead"
      confidence: 0.6
```

#### Automated Definition Checks

```python
import yaml

with open("measures.yaml", encoding="utf-8") as f:
    cfg = yaml.safe_load(f)

kpi, okr = cfg["kpi"], cfg["okr"]
issues = []

required_kpi = ["id", "name", "formula", "unit", "frequency", "owner",
                "data_source", "baseline", "target"]
for field in required_kpi:
    if not kpi.get(field):
        issues.append(f"KPI {kpi.get('id')}: missing '{field}'")

kpi_ids = {kpi["id"]}
for kr in okr["key_results"]:
    if kr.get("kpi_ref") and kr["kpi_ref"] not in kpi_ids:
        issues.append(f"{kr['id']}: kpi_ref {kr['kpi_ref']} not defined")
    if kr["baseline"] == kr["target"]:
        issues.append(f"{kr['id']}: baseline equals target")

if len(okr["key_results"]) > 5:
    issues.append(f"Objective {okr['id']}: more than 5 key results")

print("\n".join(issues) if issues else "Measure definitions passed.")
```

**Output**

```text
Measure definitions passed.
```

These checks are illustrative. YAML parsing behavior can vary by library version, and a real implementation should add checks for units, date validity, and metric version control.

#### Governance

| Practice | Description |
| --- | --- |
| **Measures steward** | A named role maintains the KPI catalog and definitions |
| **Change control** | Changes to definitions, targets, or thresholds are logged with rationale and effective date |
| **Retirement rule** | KPIs that no longer inform decisions are retired to limit overload |
| **Data quality review** | Periodic audit of source data and calculations |
| **Separation of duties** | Where feasible, those who report a KPI are not the only ones who verify it |
| **Transparency** | Definitions and limitations are published with the results |

---

### Digital Sustainability in KPIs and OKRs

Sustainability measures cover both meanings: **sustainability of digital** (footprint, continuity, maintainability, funding durability) and **sustainability through digital** (digital capabilities that enable environmental, social, and economic goals).

| Theme | Example KPI | Example Key Result |
| --- | --- | --- |
| **Energy and emissions** | kWh and kgCO₂e per transaction or per employee | Reduce kWh per transaction by a stated percentage using metered data |
| **Hardware lifecycle** | Average age in service; reuse and certified recycling rate | Raise certified reuse or recycling rate to a stated level |
| **Continuity and resilience** | Restore test success; recovery objective attainment | Reach 100% restore-tested critical systems |
| **Vendor dependency** | Exit readiness; share of critical systems with single-vendor dependence | Document and test exit plans for all critical systems |
| **Skills continuity** | Key-person coverage | At least two trained operators for each critical system |
| **Funding durability** | Multi-year maintenance funding coverage | Secure multi-year maintenance funding for critical systems |
| **Digital substitution (paper, travel)** | Paper volume; in-person visits avoided by digital completion | Reduce paper volume per service by a stated amount |
| **Inclusion and accessibility** | Accessibility conformance; usage across user segments; assisted-digital coverage | Raise accessibility conformance to a stated level |

**Cautions specific to sustainability KPIs**

- **Rebound effects:** efficiency gains can be offset by increased use. Track absolute totals alongside intensity measures. [Inference: whether rebound occurs depends on context and should be checked with data.]
- **Boundary shifting:** moving workloads to a provider outside the measurement boundary can make an organization's footprint appear to fall without reducing real impact. State boundaries explicitly and hold them constant between periods.
- **Attribution of digital substitution benefits:** reductions in paper or travel may have causes beyond digitization. Interpret causality cautiously.
- **Estimated vs. measured:** label any estimated value as an estimate and prefer metered or documented data.
- **Equity:** an adoption-rate target can encourage steering users to digital channels in ways that exclude those with limited access. Pair adoption KPIs with accessibility and assisted-digital KPIs.

---

### Balancing a Measurement Set

A set of KPIs and OKRs should be balanced so that improving one measure does not quietly damage another.

| Pairing (counterbalance) | Rationale |
| --- | --- |
| Processing speed with **first-time-right rate** | Speed gains should not come from skipping checks |
| Digital adoption with **accessibility and assisted-digital coverage** | Adoption should not exclude people |
| Availability with **security incident rate** | Uptime should not come from weakening controls |
| Cost reduction with **recovery objective attainment** | Savings should not remove resilience |
| Energy intensity with **absolute energy use** | Efficiency should not mask growth in consumption |
| Output volume with **data quality pass rate** | Volume should not come at the expense of accuracy |

A **balanced scorecard** style organization (for example, perspectives such as service, internal process, people and learning, finance, and sustainability) is one way to structure the set. The number of KPIs should remain small enough to be reviewed in practice. [Inference: a common practitioner guideline is a handful of KPIs per dimension and a short list for executives, but the right number depends on the organization.]

---

### Worked Example: Municipal Government Digital KPIs and OKRs

**Context:** A municipal government completed a baseline maturity assessment. Priority gaps are data and records, resilience, citizen services, and sustainability. The sponsor wants a measurement system that tracks health continuously and drives improvement over the next two quarters.

**Step 1: Select KPIs from the assessment indicators.**

Each KPI reuses an assessment indicator so that data serves both purposes.

| KPI | Baseline | Target (2027 Q2) | Owner | Source |
| --- | --- | --- | --- | --- |
| Retention schedule coverage | 29% | 80% | Records Manager | Records register, sampled checks |
| Restore test success rate | 20% | 100% | IT Manager | Backup logs |
| Online application share (permits) | 12% | 60% | Permits Head | Portal and counter transaction logs |
| kWh per transaction (records systems) | 0.33 | 0.25 | Facilities Lead | Metered data, transaction counts |
| Staff meeting digital skills profile | 35% | 70% | HR Lead | Training and skills records |

**Step 2: Write OKRs that move the priority gaps.**

```yaml
okr_set:
  cycle: "2026-Q4"
  objectives:
    - id: O1
      statement: "Make critical records safe and recoverable"
      type: aspirational
      key_results:
        - {id: KR1.1, metric: restore_test_success_rate, baseline: 20, target: 100}
        - {id: KR1.2, metric: exit_plans_tested_of_8,    baseline: 0,  target: 8}
        - {id: KR1.3, metric: mttr_hours,                baseline: 18, target: 6}
    - id: O2
      statement: "Build trustworthy, well-governed data"
      type: committed
      key_results:
        - {id: KR2.1, metric: retention_schedule_coverage, baseline: 29, target: 80}
        - {id: KR2.2, metric: datasets_with_owner_steward, baseline: 25, target: 90}
    - id: O3
      statement: "Run digital operations with a lighter footprint"
      type: aspirational
      key_results:
        - {id: KR3.1, metric: server_rooms_metered_pct,   baseline: 0,    target: 100}
        - {id: KR3.2, metric: kwh_per_transaction,        baseline: 0.33, target: 0.25}
```

**Step 3: Check the quarter-end result.**

```python
import pandas as pd

results = pd.DataFrame([
    ("KR1.1", "O1", 20.0,  70.0, 100.0),
    ("KR1.2", "O1",  0.0,   4.0,   8.0),
    ("KR1.3", "O1", 18.0,  10.0,   6.0),
    ("KR2.1", "O2", 29.0,  62.0,  80.0),
    ("KR2.2", "O2", 25.0,  75.0,  90.0),
    ("KR3.1", "O3",  0.0, 100.0, 100.0),
    ("KR3.2", "O3", 0.33,  0.31,  0.25),
], columns=["kr", "objective", "baseline", "current", "target"])

results["progress"] = ((results["current"] - results["baseline"]) /
                       (results["target"] - results["baseline"])).clip(0, 1)

print(results[["kr", "progress"]].round(2).to_string(index=False))
print()
print(results.groupby("objective")["progress"].mean().round(2).to_string())
```

**Output**

```text
   kr  progress
KR1.1      0.62
KR1.2      0.50
KR1.3      0.67
KR2.1      0.65
KR2.2      0.77
KR3.1      1.00
KR3.2      0.25

objective
O1    0.60
O2    0.71
O3    0.62
```

**Step 4: Interpretation.**

- **O1** (aspirational) at 0.60 is solid progress on a stretch goal. The exit-plan key result lags because it depends on vendor cooperation, which is an identified dependency.
- **O2** (committed) at 0.71 is below full delivery. As a committed objective, it should trigger review of whether capacity or priority needs adjustment.
- **O3** shows an expected pattern: metering (an output) completed first, while the intensity outcome has barely moved. Measurement had to exist before improvement could be demonstrated, so the low KR3.2 score is not a failure of effort. The sponsor should also check absolute energy use to see whether growth in transactions is masking reductions.
- Values are illustrative and do not represent a real assessment.

**Step 5: Feed back into the maturity cycle.**

KPI history becomes system-generated evidence for the next assessment. The restore test logs and metered energy data satisfy the strongest tier of the evidence rules, supporting a re-scoring of the Technology and Sustainability dimensions if thresholds are met.

---

### Common Pitfalls and Mitigations

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Too many KPIs | Dashboards no one acts on | Limit to decision-relevant measures; retire unused ones |
| Vanity metrics | Impressive numbers with no decisions attached | Require each KPI to name the decision it informs |
| Activity-based key results | "Complete X tasks" scored as success | Rewrite as outcomes with baseline and target |
| Initiatives disguised as key results | Project milestones dominate OKRs | Keep initiatives separate beneath key results |
| No baseline | Progress cannot be calculated | Measure baseline before setting targets |
| Targets set without capacity check | Chronic failure or demotivation | Test feasibility; label committed vs. aspirational |
| Sandbagging | Easy targets always achieved | Use aspirational OKRs and review target difficulty |
| Goodhart effects and gaming | Measure improves while real performance does not | Counterbalancing KPIs, validation, evidence rules |
| OKRs used for performance appraisal | Candor and ambition decline | Separate OKR scoring from individual evaluation |
| Ambiguous definitions | Different teams compute different values | Metric specification with formula and boundary |
| Manual, inconsistent data | Unreliable trends | Automate and validate; document lineage |
| Reacting to noise | Overreaction to normal variation | Control limits, trend windows |
| Percentages from tiny denominators | Large swings from one case | Show counts; avoid trend claims |
| Sustainability boundary drift | Footprint falls only because scope shrank | Hold boundaries constant; state them with results |
| Intensity without absolute totals | Efficiency masks rising consumption | Track both |
| Adoption pushed without inclusion | Excluded user groups | Pair with accessibility and assisted-digital KPIs |
| Disconnected from maturity model | KPIs and assessment diverge | Reuse assessment indicators; map KPIs to levels |
| Static measure set | KPIs outlive their purpose | Annual review tied to the assessment cycle |

---

### Digital KPI and OKR Checklist

- [ ] Strategic objectives and priority maturity gaps identified as the basis for measures
- [ ] Each KPI linked to a capability, dimension, and objective
- [ ] Each KPI has a full metric specification (formula, unit, source, frequency, owner, boundary)
- [ ] Baselines measured before targets are set
- [ ] Targets and RAG thresholds fixed in advance and version-controlled
- [ ] Mix of leading and lagging, and of output and outcome indicators
- [ ] Counterbalancing indicators paired to prevent harmful side effects
- [ ] Sustainability and resilience KPIs included, with stated boundaries and methods
- [ ] Inclusion and accessibility measures included alongside adoption measures
- [ ] Objectives limited in number and written qualitatively
- [ ] Key results outcome-based, measurable, and verifiable, with owners
- [ ] Committed vs. aspirational OKRs labeled
- [ ] Initiatives tracked separately from key results
- [ ] Scoring and interpretation bands defined and applied consistently
- [ ] Review cadence set (check-ins, monthly, quarterly, annual)
- [ ] Data sourcing automated and validated where feasible, with lineage recorded
- [ ] Personal data protection and data minimization applied to measurement
- [ ] KPI mapping to maturity-level thresholds documented
- [ ] Governance in place: steward, change control, retirement rule
- [ ] KPI history preserved as evidence for the next maturity assessment

---

### Conclusion

KPIs and OKRs turn digital maturity from a periodic score into a managed, continuously improving capability. KPIs monitor the health and performance of capabilities between assessments, while OKRs focus effort on closing the highest-priority gaps within a defined cycle. Both work only when they are tied to capabilities and strategic objectives, precisely defined with baselines, targets, owners, and sources, and balanced so that gains in one measure do not hide losses in another. Reusing assessment indicators as KPIs creates a single evidence base, so system-generated data supports both ongoing management and the next maturity scoring. For sustainability, explicit boundaries, metered data, absolute and intensity measures together, and inclusion safeguards are what keep footprint, continuity, and equity measurement credible. Governed as versioned, transparent data and reviewed on a regular cadence, KPIs and OKRs provide the operating rhythm that sustains digital maturity improvement over time.

**Related Topics**

- Indicator design and metric specification
- Balanced scorecard and performance management frameworks
- Gap analysis and roadmap prioritization
- Dashboards and data visualization for performance reporting
- Statistical process control for service KPIs
- Digital footprint measurement and GHG boundary approaches
- Evidence rules and the evidence register
- Benefits realization management
- Service level objectives and service level agreements
- Governance of performance data and data quality